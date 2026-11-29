import 'package:collection/collection.dart';
import 'package:kuber/core/motion/route_styles.dart';
import 'package:flutter/material.dart';
import '../../../shared/widgets/kuber_list.dart';
import '../../../shared/widgets/kuber_app_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/motion/kuber_haptics.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/services/attachment_service.dart';
import '../../../core/services/shortcut_pin_service.dart';
import '../../../core/utils/account_helpers.dart';
import '../../../core/utils/icon_mapper.dart';
import '../../../core/utils/transfer_helpers.dart';
import '../../accounts/data/account.dart';
import '../../accounts/providers/account_provider.dart';
import '../../categories/providers/category_provider.dart';
import '../../settings/providers/settings_provider.dart'
    show formatterProvider, NumberSystem;
import '../../../core/utils/formatters.dart';
import '../data/transaction.dart';
import '../../loans/domain/loan_engine.dart' show isEditableEmi;
import '../../loans/domain/loan_service.dart';
import '../../../shared/widgets/kuber_form_widgets.dart' show KuberAmountField, KuberCallout, KuberCalloutTone, KuberFormScaffold;
import '../data/transaction_suggestion.dart';
import '../helpers/transaction_display.dart' show linkedKindOf;
import '../providers/add_txn_prefs.dart';
import '../widgets/linked/linked_source.dart';
import '../providers/transaction_provider.dart';
import '../services/suggestion_service.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../core/models/overflow_config.dart';
import '../../../shared/widgets/app_icon_button.dart';
import '../../../shared/widgets/timed_snackbar.dart';
import '../widgets/account_picker_sheet.dart';
import '../widgets/amount_input.dart';
import '../widgets/attachments_section.dart';
import '../widgets/budget_progress_indicator.dart';
import '../widgets/category_picker_sheet.dart';
import '../widgets/date_time_tile.dart';
import '../widgets/notes_field.dart';
import '../widgets/selector_tile.dart';
import '../widgets/tags_tile.dart';
import '../widgets/transaction_suggestion_overlay.dart';
import '../widgets/transaction_type_selector.dart';
import '../widgets/transfer_account_tile.dart';
import '../../reminders/providers/reminders_provider.dart';
import '../../tags/data/tag.dart';
import '../../tags/providers/tag_providers.dart';
import '../../tags/widgets/tag_selector_bottom_sheet.dart';
import '../../tutorial/models/tutorial_step_keys.dart';

/// Pin spec for the Add Transaction home-screen shortcut (app-bar overflow >
/// Add to home screen). Mirrors the static `add_transaction` shortcut.
const _kAddTxnPinSpec = PinShortcutSpec(
  shortcutId: 'add_transaction',
  shortLabel: 'Add',
  longLabel: 'Add Transaction',
  iconDrawable: 'ic_shortcut_add',
  deepLink: 'kuber://app/add-transaction',
);

class AddTransactionScreen extends ConsumerStatefulWidget {
  /// The new transaction's default date; goldens pin it.
  @visibleForTesting
  static DateTime Function() now = DateTime.now;

  final Transaction? transaction;
  final String? initialType;
  final int? initialAccountId;

  /// Pre-fill support for Kuber Notes tap-to-convert and Reminders
  /// "Add as transaction" (create mode only).
  final double? initialAmount;
  final String? initialName;
  final int? initialCategoryId;

  /// KuberNote.id recorded as the created transaction's provenance.
  final String? sourceNoteId;

  /// Reminder.id — after a successful save, offers a "Mark reminder done"
  /// snackbar action (offer/confirm pattern; never auto-completes).
  final int? sourceReminderId;

  const AddTransactionScreen({
    super.key,
    this.transaction,
    this.initialType,
    this.initialAccountId,
    this.initialAmount,
    this.initialName,
    this.initialCategoryId,
    this.sourceNoteId,
    this.sourceReminderId,
  });

  @override
  ConsumerState<AddTransactionScreen> createState() =>
      _AddTransactionScreenState();
}

class _AddTransactionScreenState extends ConsumerState<AddTransactionScreen> {
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _notesController = TextEditingController();
  final _nameFocusNode = FocusNode();
  final _amountFocusNode = FocusNode();
  final _notesFocusNode = FocusNode();

  String _type = 'expense';
  int? _selectedCategoryId;
  int? _selectedAccountId;
  int? _selectedFromAccountId;
  int? _selectedToAccountId;
  DateTime _selectedDate = AddTransactionScreen.now();
  bool _suppressSuggestions = false;
  int _suggestGen = 0;
  static const _suggestDebounce = Duration(milliseconds: 150);
  List<Tag> _selectedTags = [];
  Set<int>? _initialTagIds; // transfer edit: tags as loaded

  // Attachment state
  List<String> _attachmentPaths = [];
  final List<String> _pendingAttachments = [];
  final Set<String> _removedAttachments = {};

  int get _totalAttachmentCount =>
      _attachmentPaths.length +
      _pendingAttachments.length -
      _removedAttachments.length;

  List<String> get _displayPaths => [
    ..._attachmentPaths.where((p) => !_removedAttachments.contains(p)),
    ..._pendingAttachments,
  ];

  bool get _isEditing => widget.transaction != null;

  // A2: a loan EMI's split. EMI amount (the amount field), Principal and
  // Interest are linked: banks fix the month's interest first, so a new EMI
  // amount moves Principal; editing one part fills the other.
  final _principalController = TextEditingController();
  final _interestController = TextEditingController();
  bool _syncingSplit = false;
  bool get _isEmi => _isEditing && isEditableEmi(widget.transaction!);

  double _num(TextEditingController c) => KuberAmountField.valueOf(c);

  String _fmtPart(double v) {
    final f = ref.read(formatterProvider);
    final d = f.currency.decimals;
    return CurrencyInputFormatter(isIndian: f.system == NumberSystem.indian, decimals: d)
        .format(v.toStringAsFixed(d));
  }

  void _setPart(TextEditingController c, double v) {
    _syncingSplit = true;
    c.text = _fmtPart(v);
    _syncingSplit = false;
  }

  void _onEmiAmountChanged() {
    if (_syncingSplit || !_isEmi) return;
    _setPart(_principalController, _num(_amountController) - _num(_interestController));
    setState(() {});
  }

  void _onPrincipalChanged(String _) {
    if (_syncingSplit) return;
    _setPart(_interestController, _num(_amountController) - _num(_principalController));
    setState(() {});
  }

  void _onInterestChanged(String _) {
    if (_syncingSplit) return;
    _setPart(_principalController, _num(_amountController) - _num(_interestController));
    setState(() {});
  }

  bool get _splitInvalid =>
      _isEmi && (_num(_principalController) < 0 || _num(_interestController) < 0);

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      final t = widget.transaction!;
      _nameController.text = t.name;
      _amountController.text = _fmtPart(t.amount);
      _notesController.text = t.notes ?? '';
      _type = t.isTransfer ? 'transfer' : t.type;
      _selectedCategoryId = int.tryParse(t.categoryId);
      _selectedAccountId = int.tryParse(t.accountId);
      _selectedDate = t.createdAt;
      if (t.isTransfer) {
        _selectedFromAccountId = int.tryParse(t.accountId);
        _loadTransferPair(t);
      }
      _attachmentPaths = List.from(t.attachmentPaths);
      if (!t.isTransfer) _loadTags();
      if (_isEmi) {
        _principalController.text = _fmtPart(t.principalPart!);
        _interestController.text = _fmtPart(t.interestPart!);
        _amountController.addListener(_onEmiAmountChanged);
      }
    } else {
      _type = widget.initialType ?? 'expense';
      _selectedAccountId = widget.initialAccountId;
      _selectedCategoryId = widget.initialCategoryId;
      if (widget.initialName != null && widget.initialName!.isNotEmpty) {
        _nameController.text = widget.initialName!;
      }
      final amount = widget.initialAmount;
      if (amount != null && amount > 0) {
        _amountController.text = _fmtPart(amount);
        // A prefilled entry already has its amount; a suggestion overlay
        // popping over it would fight the prefill.
        _suppressSuggestions = true;
      }
    }
  }

  static bool _categoryFits(String catType, String type) =>
      catType == 'both' || catType == type;

  void _onTypeChanged(String newType) {
    setState(() {
      _type = newType;
      if (_selectedCategoryId != null) {
        final categories = ref.read(categoryListProvider).valueOrNull ?? [];
        final selectedCat = categories
            .where((c) => c.id == _selectedCategoryId)
            .firstOrNull;
        if (selectedCat != null) {
          if (!_categoryFits(selectedCat.type, newType)) {
            _selectedCategoryId = null;
          }
        }
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.removeListener(_onEmiAmountChanged);
    _amountController.dispose();
    _principalController.dispose();
    _interestController.dispose();
    _notesController.dispose();
    _nameFocusNode.dispose();
    _amountFocusNode.dispose();
    _notesFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadTags() async {
    if (widget.transaction == null) return;
    final tags = await ref
        .read(tagRepositoryProvider)
        .getTagsForTransaction(widget.transaction!.id);
    if (mounted) {
      setState(() => _selectedTags = tags);
    }
  }

  Future<void> _loadTransferPair(Transaction t) async {
    final pair = t.transferId == null
        ? null
        : await ref
              .read(transactionRepositoryProvider)
              .findTransferPair(t.transferId!, t.id);
    // Tags live on the expense leg, whichever leg was opened.
    final tagLegId = t.type == 'expense' || pair == null ? t.id : pair.id;
    final tags =
        await ref.read(tagRepositoryProvider).getTagsForTransaction(tagLegId);
    if (!mounted) return;
    setState(() {
      if (pair != null) _selectedToAccountId = int.tryParse(pair.accountId);
      _selectedTags = tags;
      _initialTagIds = tags.map((t) => t.id).toSet();
    });
  }

  Color get _typeColor {
    final cs = Theme.of(context).colorScheme;
    if (_type == 'transfer') return cs.primary;
    return _type == 'income'
        ? context.kuberMoney.income
        : context.kuberMoney.expense;
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final textTheme = theme.textTheme;
    final categoryMap = ref.watch(categoryMapProvider);
    final accounts = ref.watch(accountListProvider);
    final linked = _linkedInfo(watch: true);

    // Listen for pending category selection from Add Category flow
    ref.listen<int?>(pendingCategorySelectionProvider, (_, catId) {
      if (catId != null) {
        setState(() => _selectedCategoryId = catId);
        ref.read(pendingCategorySelectionProvider.notifier).state = null;
      }
    });

    // Listen for pending account selection from Add Account flow
    ref.listen<int?>(pendingAccountSelectionProvider, (_, accId) {
      if (accId != null) {
        setState(() {
          if (_type == 'transfer') {
            if (_selectedFromAccountId == null) {
              _selectedFromAccountId = accId;
            } else {
              _selectedToAccountId ??= accId;
            }
          } else {
            _selectedAccountId = accId;
          }
        });
        ref.read(pendingAccountSelectionProvider.notifier).state = null;
      }
    });

    return KuberFormScaffold(
      // Full-screen form header (board 3.4): close, title, overflow with
      // "Add to home screen" in add mode only.
      appBar: KuberAppBar(
        showBack: true,
        closeIcon: true,
        onBack: () => context.pop(),
        title: _isEditing
            ? (_type == 'transfer'
                  ? context.l10n.editTransfer
                  : context.l10n.editTransaction)
            : context.l10n.addTransaction,
        pinShortcut: _isEditing ? null : _kAddTxnPinSpec,
        overflowConfig: _isEditing
            ? null
            : KuberOverflowConfig(items: [
                KuberOverflowItem(
                  icon: Icons.tune_rounded,
                  label: context.l10n.addFormConfigure,
                  onTap: () =>
                      context.push('/more/settings/preferences/add-transaction'),
                ),
              ]),
        actions: linked == null
            ? null
            : [
                AppIconButton(
                  icon: Icons.delete_outline_rounded,
                  semanticLabel: context.l10n.deleteLabel,
                  onPressed: () => showLinkedWhySheet(context, ref, linked,
                      delete: true),
                ),
              ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (linked != null)
            ..._buildLinkedBody(linked, accounts)
          else ...[
          // Type segmented button
          TransactionTypeSelector(
            key: TutorialStepKeys.transactionTypeToggle,
            selected: _type,
            onSelected: _onTypeChanged,
            enabled: !_isEditing,
          ),
          const SizedBox(height: KuberSpace.lg),

          if (_type == 'transfer')
            _buildTransferForm(cs, textTheme, accounts)
          else ...[
            // Name field with autocomplete
            _buildAutocompleteField(cs, textTheme),
            const SizedBox(height: KuberSpace.sm),

            // Amount input
            AmountInput(
              key: TutorialStepKeys.amountField,
              controller: _amountController,
              amountColor: _typeColor,
            ),
            const SizedBox(height: KuberSpace.lg),
            if (_isEmi) ...[
              _buildEmiSplitFields(),
              const SizedBox(height: KuberSpace.lg),
            ],

            // Category + Account selector tiles
            _buildCategoryAccountRow(cs, categoryMap, accounts),
            if (_type == 'expense')
              _overLimitWarning(accounts.valueOrNull ?? const [], _selectedAccountId),
            if (_selectedCategoryId != null) ...[
              const SizedBox(height: KuberSpace.md),
              BudgetProgressIndicator(
                categoryId: _selectedCategoryId!.toString(),
              ),
            ],
            const SizedBox(height: KuberSpace.lg),

            // Shared form fields
            ..._buildSharedFormFields(showNotesPrefixIcon: false),
          ],
          ],

          // Save & Add Another — only for new (non-edit) entries.
          // Sits in the scrolling form area, NOT in the sticky
          // bottom bar. Preserves type/account/category/date and
          // clears amount/name/notes after a successful save.
          if (!_isEditing) ...[
            AppButton(
              label: context.l10n.saveAndAddAnother,
              type: AppButtonType.outline,
              fullWidth: true,
              onPressed: () => _save(keepOpen: true),
            ),
          ],
        ],
      ),
      bottomAction: _buildSaveButton(cs),
    );
  }

  /// The source of a loan / ledger / investment transaction being edited, or
  /// null (normal form). Field check first, so nothing else pays for the
  /// provider. A source that no longer exists reads as null: fully editable.
  LinkedSourceInfo? _linkedInfo({bool watch = false}) {
    final t = widget.transaction;
    if (t == null || linkedKindOf(t) == null) return null;
    final v = watch
        ? ref.watch(linkedSourceInfoProvider(t))
        : ref.read(linkedSourceInfoProvider(t));
    return v.valueOrNull;
  }

  /// Linked edit page (v71.D1): the source banner, amount / type / date /
  /// account as locked fields ("Set by {source}"), then note, tags and
  /// attachments ("You can change").
  List<Widget> _buildLinkedBody(
    LinkedSourceInfo info,
    AsyncValue<List<Account>> accounts,
  ) {
    final l = context.l10n;
    final t = widget.transaction!;
    final fmt = ref.watch(formatterProvider);
    final account = accounts.valueOrNull
        ?.firstWhereOrNull((a) => a.id.toString() == t.accountId);
    final income = t.type == 'income';
    Widget locked(String label, String value, IconData icon) => Padding(
      padding: const EdgeInsets.only(bottom: KuberSpace.md),
      child: LockedField(
        label: label,
        value: value,
        icon: icon,
        onTap: () => showLinkedWhySheet(context, ref, info, field: label),
      ),
    );
    return [
      LinkedSourceBanner(info: info),
      const SizedBox(height: KuberSpace.lg),
      KuberSectionHeader(title: l.addFormSetBy(info.name)),
      locked(l.amountTitle, fmt.formatCurrency(t.amount), Icons.payments_outlined),
      locked(
        l.typeLabel,
        income ? l.incomeLabel : l.expenseLabel,
        income ? Icons.south_west_rounded : Icons.north_east_rounded,
      ),
      locked(
        l.dateTimeTitle,
        DateTimeTile.formatDate(context, t.createdAt),
        Icons.calendar_today,
      ),
      locked(
        l.accountLabel,
        account?.name ?? '',
        account != null ? resolveAccountIcon(account) : Icons.account_balance_outlined,
      ),
      const SizedBox(height: KuberSpace.sm),
      KuberSectionHeader(title: l.addFormYouCanChange),
      NotesField(
        key: TutorialStepKeys.notesField,
        controller: _notesController,
        showPrefixIcon: true,
      ),
      const SizedBox(height: KuberSpace.md),
      KuberGroup(
        children: [
          TagsTile(selectedTags: _selectedTags, onTap: _showTagSelector),
          AttachmentsSection(
            displayPaths: _displayPaths,
            canAdd: _totalAttachmentCount < 5,
            onFileAdded: (path) =>
                setState(() => _pendingAttachments.add(path)),
            onFileRemoved: _removeAttachment,
          ),
        ],
      ),
      const SizedBox(height: KuberSpace.lg),
    ];
  }

  /// Overdraft: spending past the limit is allowed, with a warning.
  Widget _overLimitWarning(List<Account> accounts, int? accountId) {
    final a = accounts.where((x) => x.id == accountId).firstOrNull;
    final limit = a?.creditLimit;
    if (a == null || !a.isOverdraft || limit == null || limit <= 0) {
      return const SizedBox.shrink();
    }
    final balance = ref.watch(accountBalanceProvider(a.id)).valueOrNull;
    if (balance == null) return const SizedBox.shrink();
    final fmt = ref.watch(formatterProvider);
    // Editing: this transaction is already in the balance.
    final old = widget.transaction;
    final already = old != null && old.accountId == '${a.id}' && old.type == 'expense' ? old.amount : 0;
    // Only the warning rebuilds as the amount is typed.
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _amountController,
      builder: (context, v, _) {
        final amount = double.tryParse(v.text.trim().replaceAll(',', '')) ?? 0;
        final over = -(balance + already - amount) - limit;
        if (over <= 0.005) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(top: KuberSpace.sm),
          child: KuberCallout.text(
            context.l10n.accountOverLimit(fmt.formatCurrency(over)),
            tone: KuberCalloutTone.warning,
          ),
        );
      },
    );
  }

  Widget _buildEmiSplitFields() {
    final l = context.l10n;
    final fmt = ref.watch(formatterProvider);
    final indian = fmt.system == NumberSystem.indian;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(
          child: KuberAmountField(
            label: l.msLoansPrincipalL,
            controller: _principalController,
            symbol: fmt.symbol,
            indianGrouping: indian,
            onChanged: _onPrincipalChanged,
          ),
        ),
        const SizedBox(width: KuberSpace.md),
        Expanded(
          child: KuberAmountField(
            label: l.msLoansInterestL,
            controller: _interestController,
            symbol: fmt.symbol,
            indianGrouping: indian,
            onChanged: _onInterestChanged,
          ),
        ),
      ]),
      const SizedBox(height: KuberSpace.xs),
      Text(
        _splitInvalid ? l.msTxnSplitErr : l.msTxnSplitHelper,
        style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: _splitInvalid
                ? Theme.of(context).colorScheme.error
                : Theme.of(context).colorScheme.onSurfaceVariant),
      ),
    ]);
  }

  /// Shared form fields: Date, Tags, Notes, Attachments.
  /// Used by both normal and transfer forms.
  List<Widget> _buildSharedFormFields({required bool showNotesPrefixIcon}) {
    // Date, Tags and Attachments as one grouped list of navigation rows, then
    // the note field (board 3.4, density-audit: 5 tiles -> 1 group).
    return [
      KuberGroup(
        children: [
          DateTimeTile(selectedDate: _selectedDate, onTap: _pickDate),
          TagsTile(
            key: TutorialStepKeys.tagsPicker,
            selectedTags: _selectedTags,
            onTap: _showTagSelector,
          ),
          AttachmentsSection(
            displayPaths: _displayPaths,
            canAdd: _totalAttachmentCount < 5,
            onFileAdded: (path) =>
                setState(() => _pendingAttachments.add(path)),
            onFileRemoved: _removeAttachment,
          ),
        ],
      ),
      const SizedBox(height: KuberSpace.lg),
      NotesField(
        key: TutorialStepKeys.notesField,
        controller: _notesController,
        focusNode: showNotesPrefixIcon ? null : _notesFocusNode,
        showPrefixIcon: showNotesPrefixIcon,
      ),
      const SizedBox(height: KuberSpace.lg),
    ];
  }

  // ── Transfer Form ────────────────────────────────────────────────────────

  Widget _buildTransferForm(
    ColorScheme cs,
    TextTheme textTheme,
    AsyncValue<List<Account>> accounts,
  ) {
    final accs = accounts.valueOrNull ?? [];
    final fromAccount = _selectedFromAccountId != null
        ? accs.where((a) => a.id == _selectedFromAccountId).firstOrNull
        : null;
    final toAccount = _selectedToAccountId != null
        ? accs.where((a) => a.id == _selectedToAccountId).firstOrNull
        : null;

    // Determine transfer subtype
    TransferSubtype? subtype;
    if (fromAccount != null && toAccount != null) {
      subtype = getTransferSubtype(fromAccount, toAccount);
    }

    Color bgColor;
    Color txtColor;
    // Subtype badge colours (board 3.4): CC payment income container, CC
    // withdrawal expense container, CC transfer warning container.
    final money = context.kuberMoney;
    if (subtype == TransferSubtype.creditCardPayment) {
      bgColor = money.incomeContainer;
      txtColor = money.onIncomeContainer;
    } else if (subtype == TransferSubtype.creditCardWithdrawal) {
      bgColor = money.expenseContainer;
      txtColor = money.onExpenseContainer;
    } else if (subtype == TransferSubtype.creditCardTransfer) {
      bgColor = money.warningContainer;
      txtColor = money.onWarningContainer;
    } else {
      bgColor = cs.primaryContainer;
      txtColor = cs.onPrimaryContainer;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Subtype badge
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: subtype != null && subtype != TransferSubtype.normalTransfer
              ? Container(
                  key: ValueKey(subtype),
                  padding: const EdgeInsets.symmetric(
                    horizontal: KuberSpace.md,
                    vertical: KuberSpace.sm,
                  ),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: KuberShape.mediumR,
                  ),
                  child: Text(
                    transferSubtypeLabel(context.l10n, subtype),
                    style: textTheme.labelLarge?.copyWith(color: txtColor),
                    textAlign: TextAlign.center,
                  ),
                )
              : const SizedBox.shrink(key: ValueKey('empty')),
        ),
        if (subtype != null && subtype != TransferSubtype.normalTransfer)
          const SizedBox(height: KuberSpace.sm),

        // Amount input (shared widget)
        AmountInput(
          key: TutorialStepKeys.amountField,
          controller: _amountController,
          focusNode: _amountFocusNode,
          amountColor: cs.onSurface,
        ),
        const SizedBox(height: KuberSpace.lg),

        // From / To in one grouped list, the swap button sitting on the
        // divider between them (board 3.4).
        Stack(
          alignment: Alignment.center,
          children: [
            KuberGroup(
              children: [
                TransferAccountTile(
                  label: context.l10n.fromAccount,
                  account: fromAccount,
                  onTap: () => _showTransferAccountPicker(
                    isFrom: true,
                    excludeId: _selectedToAccountId,
                  ),
                ),
                TransferAccountTile(
                  label: context.l10n.toAccount,
                  account: toAccount,
                  onTap: () => _showTransferAccountPicker(
                    isFrom: false,
                    excludeId: _selectedFromAccountId,
                  ),
                ),
              ],
            ),
            Positioned(
              right: 56,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    final temp = _selectedFromAccountId;
                    _selectedFromAccountId = _selectedToAccountId;
                    _selectedToAccountId = temp;
                  });
                },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: cs.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.swap_vert_rounded,
                    color: cs.onPrimary,
                    size: 22,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: KuberSpace.lg),

        // Shared form fields (date, tags, notes, attachments)
        ..._buildSharedFormFields(showNotesPrefixIcon: true),
      ],
    );
  }

  // ── Autocomplete ─────────────────────────────────────────────────────────

  Widget _buildAutocompleteField(ColorScheme cs, TextTheme textTheme) {
    return RawAutocomplete<TransactionSuggestion>(
      textEditingController: _nameController,
      focusNode: _nameFocusNode,
      displayStringForOption: (s) => s.displayName,
      optionsBuilder: (textEditingValue) async {
        final gen = ++_suggestGen;
        if (_suppressSuggestions) {
          _suppressSuggestions = false;
          return const [];
        }
        final query = textEditingValue.text.trim();
        if (query.isEmpty) return const [];
        // Debounce: the query only runs once typing pauses, so it never
        // competes with a keystroke.
        await Future<void>.delayed(_suggestDebounce);
        if (gen != _suggestGen || !mounted) return const [];
        try {
          return await ref.read(suggestionServiceProvider).search(query);
        } catch (_) {
          return const [];
        }
      },
      onSelected: (suggestion) {
        _suppressSuggestions = true;
        _applySuggestion(suggestion);
      },
      fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
        return TextField(
          key: TutorialStepKeys.descriptionField,
          controller: controller,
          focusNode: focusNode,
          autofocus: !_isEditing,
          textCapitalization: TextCapitalization.sentences,
          style: textTheme.bodyLarge?.copyWith(color: cs.onSurface),
          decoration: InputDecoration(
            hintText: context.l10n.addFormNameOptional,
            hintStyle: textTheme.bodyLarge?.copyWith(
              color: cs.onSurfaceVariant,
            ),
            prefixIcon: Icon(Icons.edit_outlined, color: cs.onSurfaceVariant),
          ),
        );
      },
      optionsViewBuilder: (context, onSelected, options) =>
          TransactionSuggestionOverlay(
            key: TutorialStepKeys.suggestionList,
            options: options,
            onSelected: onSelected,
          ),
    );
  }

  // ── Category + Account Row ───────────────────────────────────────────────

  Widget _buildCategoryAccountRow(
    ColorScheme cs,
    AsyncValue<Map<int, dynamic>> categoryMap,
    AsyncValue<List<Account>> accounts,
  ) {
    return Row(
      children: [
        Expanded(
          child: categoryMap.when(
            loading: () =>
                _buildSelectorTilePlaceholder(context.l10n.categoryUpper),
            error: (_, _) =>
                _buildSelectorTilePlaceholder(context.l10n.categoryUpper),
            data: (catMap) {
              final cat = _selectedCategoryId != null
                  ? catMap[_selectedCategoryId]
                  : null;
              return SelectorTile(
                key: TutorialStepKeys.categoryPicker,
                label: context.l10n.categoryUpper,
                icon: cat != null
                    ? IconMapper.fromString(cat.icon)
                    : Icons.category_outlined,
                value: cat?.name ?? context.l10n.selectLabel,
                isPlaceholder: cat == null,
                iconColor: cat != null
                    ? Color(cat.colorValue)
                    : cs.onSurfaceVariant,
                onTap: () => _showCategoryPicker(),
              );
            },
          ),
        ),
        const SizedBox(width: KuberSpace.md),
        Expanded(
          child: accounts.when(
            loading: () =>
                _buildSelectorTilePlaceholder(context.l10n.fromAccount),
            error: (_, _) =>
                _buildSelectorTilePlaceholder(context.l10n.fromAccount),
            data: (accs) {
              final acc = _selectedAccountId != null
                  ? accs.where((a) => a.id == _selectedAccountId).firstOrNull
                  : null;
              return SelectorTile(
                key: TutorialStepKeys.accountPicker,
                label: context.l10n.fromAccount,
                icon: acc != null
                    ? resolveAccountIcon(acc)
                    : Icons.account_balance_wallet_outlined,
                value: acc?.name ?? context.l10n.selectLabel,
                isPlaceholder: acc == null,
                iconColor: acc != null
                    ? resolveAccountColor(acc)
                    : cs.onSurfaceVariant,
                onTap: () => _showAccountPicker(),
              );
            },
          ),
        ),
      ],
    );
  }

  // ── Save Button ──────────────────────────────────────────────────────────

  Widget _buildSaveButton(ColorScheme cs) {
    return AppButton(
      label: _isEditing
          ? (_type == 'expense'
                ? context.l10n.updateExpense
                : _type == 'income'
                ? context.l10n.updateIncome
                : context.l10n.updateTransferBtn)
          : (_type == 'expense'
                ? context.l10n.saveExpense
                : _type == 'income'
                ? context.l10n.saveIncome
                : context.l10n.saveTransferBtn),
      type: AppButtonType.primary,
      fullWidth: true,
      onPressed: _save,
    );
  }

  Widget _buildSelectorTilePlaceholder(String label) {
    final cs = Theme.of(context).colorScheme;
    return SelectorTile(
      label: label,
      icon: Icons.hourglass_empty,
      value: '...',
      isPlaceholder: true,
      iconColor: cs.onSurfaceVariant,
      onTap: () {},
    );
  }

  // ── Pickers ──────────────────────────────────────────────────────────────

  void _showCategoryPicker() {
    FocusScope.of(context).unfocus();
    final cs = Theme.of(context).colorScheme;
    showModalBottomSheet(
      sheetAnimationStyle: kuberSheetStyle(context),
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: cs.surfaceContainerLow,
      shape: const RoundedRectangleBorder(borderRadius: KuberShape.sheetR),
      builder: (_) => CategoryPickerSheet(
        selectedCategoryId: _selectedCategoryId,
        defaultType: _type == 'transfer' ? null : _type,
        onSelected: (id) {
          setState(() => _selectedCategoryId = id);
          Navigator.pop(context);
        },
      ),
    ).then((_) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) FocusScope.of(context).unfocus();
      });
    });
  }

  void _showAccountPicker() {
    FocusScope.of(context).unfocus();
    final cs = Theme.of(context).colorScheme;
    showModalBottomSheet(
      sheetAnimationStyle: kuberSheetStyle(context),
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: cs.surfaceContainerLow,
      shape: const RoundedRectangleBorder(borderRadius: KuberShape.sheetR),
      builder: (_) => AccountPickerSheet(
        selectedAccountId: _selectedAccountId,
        onSelected: (id) {
          setState(() => _selectedAccountId = id);
          Navigator.pop(context);
        },
      ),
    ).then((_) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) FocusScope.of(context).unfocus();
      });
    });
  }

  void _showTransferAccountPicker({required bool isFrom, int? excludeId}) {
    FocusScope.of(context).unfocus();
    final cs = Theme.of(context).colorScheme;
    showModalBottomSheet(
      sheetAnimationStyle: kuberSheetStyle(context),
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: cs.surfaceContainerLow,
      shape: const RoundedRectangleBorder(borderRadius: KuberShape.sheetR),
      builder: (_) => AccountPickerSheet(
        selectedAccountId: isFrom
            ? _selectedFromAccountId
            : _selectedToAccountId,
        excludeAccountId: excludeId,
        onSelected: (id) {
          setState(() {
            if (isFrom) {
              _selectedFromAccountId = id;
            } else {
              _selectedToAccountId = id;
            }
          });
          Navigator.pop(context);
        },
      ),
    ).then((_) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) FocusScope.of(context).unfocus();
      });
    });
  }

  Future<void> _pickDate() async {
    FocusScope.of(context).unfocus();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initialDateOnly = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
    );
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDateOnly.isAfter(today) ? today : initialDateOnly,
      firstDate: DateTime(1900),
      lastDate: today,
    );
    if (picked != null && mounted) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDate),
      );
      if (!mounted) return;
      setState(() {
        _selectedDate = DateTime(
          picked.year,
          picked.month,
          picked.day,
          time?.hour ?? _selectedDate.hour,
          time?.minute ?? _selectedDate.minute,
        );
      });
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) FocusScope.of(context).unfocus();
      });
    }
  }

  void _showTagSelector() {
    FocusScope.of(context).unfocus();
    showModalBottomSheet(
      sheetAnimationStyle: kuberSheetStyle(context),
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(KuberShape.extraLarge),
        ),
      ),
      builder: (_) => TagSelectorBottomSheet(
        initialSelectedTags: _selectedTags,
        onDone: (tags) {
          setState(() => _selectedTags = tags);
        },
      ),
    ).then((_) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) FocusScope.of(context).unfocus();
      });
    });
  }

  // ── Suggestions ──────────────────────────────────────────────────────────

  /// Picking a suggestion always fills the name. The other fields follow the
  /// Configure add transaction switches and never overwrite what is typed:
  /// amount and note only when empty, tags are added to any already picked.
  void _applySuggestion(TransactionSuggestion suggestion) {
    final prefs = ref.read(addTxnPrefsProvider);
    final accounts = ref.read(accountListProvider).valueOrNull ?? [];
    final categories = ref.read(categoryListProvider).valueOrNull ?? [];
    // Edit keeps its type (the selector is locked there).
    final type = !_isEditing && suggestion.type != null && _type != 'transfer'
        ? suggestion.type!
        : _type;

    setState(() {
      _nameController.text = suggestion.displayName;
      if (type != _type) {
        _type = type;
        final cur = categories
            .firstWhereOrNull((c) => c.id == _selectedCategoryId);
        if (cur != null && !_categoryFits(cur.type, type)) {
          _selectedCategoryId = null;
        }
      }
      // The amount field uses thousands grouping (commas): strip before parsing.
      final currentAmount = double.tryParse(
        _amountController.text.trim().replaceAll(',', ''),
      );
      final amountIsEmpty = currentAmount == null || currentAmount == 0;
      if (prefs.autofillAmount && suggestion.amount != null && amountIsEmpty) {
        final isIndian =
            ref.read(formatterProvider).system == NumberSystem.indian;
        final unformattedText =
            suggestion.amount == suggestion.amount!.truncateToDouble()
            ? suggestion.amount!.toInt().toString()
            : suggestion.amount!.toStringAsFixed(2);

        _amountController.value = CurrencyInputFormatter(isIndian: isIndian)
            .formatEditUpdate(
              TextEditingValue.empty,
              TextEditingValue(
                text: unformattedText,
                selection: TextSelection.collapsed(
                  offset: unformattedText.length,
                ),
              ),
            );
      }
      if (prefs.autofillCategory && suggestion.categoryId != null) {
        // Never a category whose type conflicts with the selected type.
        final cat = categories.firstWhereOrNull(
          (c) => c.id.toString() == suggestion.categoryId,
        );
        if (cat != null && _categoryFits(cat.type, type)) {
          _selectedCategoryId = cat.id;
        }
      }
      if (prefs.autofillAccount &&
          suggestion.accountId != null &&
          accounts.any((a) => a.id.toString() == suggestion.accountId)) {
        _selectedAccountId = int.tryParse(suggestion.accountId!);
      }
    });
    if (prefs.autofillNote || prefs.autofillTags) {
      _autofillNoteAndTags(suggestion.nameLower, prefs).ignore();
    }
    _nameFocusNode.requestFocus();
  }

  /// A suggestion has no note or tags, so they come from the newest
  /// transaction with that name (one indexed lookup, only on a pick).
  Future<void> _autofillNoteAndTags(String nameLower, AddTxnPrefs prefs) async {
    final latest =
        await ref.read(suggestionServiceProvider).latestNamed(nameLower);
    if (latest == null || !mounted) return;
    final tags = prefs.autofillTags
        ? await ref.read(tagRepositoryProvider).getTagsForTransaction(latest.id)
        : const <Tag>[];
    if (!mounted) return;
    final note = latest.notes?.trim() ?? '';
    setState(() {
      if (prefs.autofillNote &&
          note.isNotEmpty &&
          _notesController.text.trim().isEmpty) {
        _notesController.text = note;
      }
      final have = _selectedTags.map((t) => t.id).toSet();
      final add = tags.where((t) => !have.contains(t.id)).toList();
      if (add.isNotEmpty) _selectedTags = [..._selectedTags, ...add];
    });
  }

  // ── Save Logic ───────────────────────────────────────────────────────────

  /// When [keepOpen] is true (the "Save & Add Another" path), the form stays
  /// mounted after a successful save. Amount/name/notes are cleared while
  /// type, account, category, and date are preserved; focus returns to the
  /// amount field. Disabled in edit mode.
  Future<void> _save({bool keepOpen = false}) async {
    final l10n = context.l10n;
    // A linked transaction saves only note, tags and attachments.
    final locked = _linkedInfo() != null;
    if (_type == 'transfer') {
      await _saveTransfer(keepOpen: keepOpen);
      return;
    }

    // The name is optional: spaces-only is stored empty.
    final name = _nameController.text.trim();
    final amount = double.tryParse(
      _amountController.text.trim().replaceAll(',', ''),
    );

    if (!locked) {
      if (amount == null || amount <= 0) {
        KuberHaptics.reject();
        showKuberSnackBar(context, l10n.enterValidAmount, isError: true);
        return;
      }
      if (_selectedCategoryId == null) {
        KuberHaptics.reject();
        showKuberSnackBar(context, l10n.selectCategoryError, isError: true);
        return;
      }
      if (_selectedAccountId == null) {
        KuberHaptics.reject();
        showKuberSnackBar(context, l10n.selectAccountError, isError: true);
        return;
      }
      if (_splitInvalid) {
        KuberHaptics.reject();
        showKuberSnackBar(context, l10n.msTxnSplitErr, isError: true);
        return;
      }
    }
    final t = _isEditing ? widget.transaction! : Transaction();
    if (!locked) _fillFields(t, name, amount!);
    t.notes = _notesController.text.trim().isEmpty
        ? null
        : _notesController.text.trim();
    t.updatedAt = DateTime.now();
    if (!_isEditing && widget.sourceNoteId != null) {
      t.sourceNoteId = widget.sourceNoteId;
    }

    // Set attachment paths for existing attachments (edit mode)
    if (_isEditing) {
      t.attachmentPaths = _attachmentPaths
          .where((p) => !_removedAttachments.contains(p))
          .toList();
    }
    await _persist(t, keepOpen: keepOpen, upsertSuggestion: !locked);
  }

  /// The fields a linked transaction locks (everything but note, tags and
  /// attachments).
  void _fillFields(Transaction t, String name, double amount) {
    t.name = name;
    if (_isEmi) {
      // The two parts always add up to the EMI amount.
      final d = ref.read(formatterProvider).currency.decimals;
      final interest = double.parse(_num(_interestController).toStringAsFixed(d));
      LoanService.applyEditedSplit(t,
          amount: amount,
          principal: double.parse((amount - interest).toStringAsFixed(d)),
          interest: interest);
    }
    t.amount = amount;
    t.type = _type;
    t.categoryId = _selectedCategoryId.toString();
    t.accountId = _selectedAccountId.toString();
    t.nameLower = name.toLowerCase();
    t.createdAt = _selectedDate;
  }

  Future<void> _persist(
    Transaction t, {
    required bool keepOpen,
    required bool upsertSuggestion,
  }) async {
    final l10n = context.l10n;
    try {
      final int resultId;
      if (_isEditing) {
        resultId = await ref
            .read(transactionListProvider.notifier)
            .updateTransaction(t);
      } else {
        resultId = await ref.read(transactionListProvider.notifier).add(t);
      }
      if (upsertSuggestion) {
        ref.read(suggestionServiceProvider).upsertSuggestion(t).ignore();
      }

      // Save attachments
      if (_pendingAttachments.isNotEmpty || _removedAttachments.isNotEmpty) {
        await _saveAttachments(resultId);
      }

      // Save tags
      await ref
          .read(tagRepositoryProvider)
          .updateTransactionTags(
            resultId,
            _selectedTags.map((tag) => tag.id).toList(),
          );
    } catch (e) {
      if (mounted) {
        showKuberSnackBar(context, l10n.failedToSave('$e'), isError: true);
      }
      return;
    }

    if (!mounted) return;

    KuberHaptics.confirm();
    if (keepOpen && !_isEditing) {
      _resetForAnother(l10n.addAnotherPrompt);
      return;
    }

    context.pop();
    final reminderId = widget.sourceReminderId;
    if (!_isEditing && reminderId != null) {
      // Offer/confirm pattern — never auto-complete the reminder.
      showKuberSnackBar(
        context,
        'Transaction added',
        actionLabel: 'Mark reminder done',
        onAction: () {
          ref.read(remindersRepositoryProvider).markDone(reminderId).ignore();
        },
      );
    } else {
      showKuberSnackBar(
        context,
        _isEditing ? l10n.transactionUpdated : l10n.transactionSaved,
      );
    }
  }

  /// Clears the inputs that change per-entry while preserving the
  /// "scaffolding" the user already picked (type, account, category, date).
  void _resetForAnother(String message) {
    setState(() {
      _nameController.clear();
      _amountController.clear();
      _notesController.clear();
      _selectedTags = [];
      _pendingAttachments.clear();
      _removedAttachments.clear();
      _attachmentPaths = [];
    });
    _nameFocusNode.requestFocus();
    showKuberSnackBar(context, message);
  }

  Future<void> _saveTransfer({bool keepOpen = false}) async {
    final l10n = context.l10n;
    final amount = double.tryParse(
      _amountController.text.trim().replaceAll(',', ''),
    );
    if (amount == null || amount <= 0) {
      KuberHaptics.reject();
      showKuberSnackBar(context, l10n.enterValidAmount, isError: true);
      return;
    }
    if (_selectedFromAccountId == null) {
      KuberHaptics.reject();
      showKuberSnackBar(context, l10n.selectSourceAccount, isError: true);
      return;
    }
    if (_selectedToAccountId == null) {
      KuberHaptics.reject();
      showKuberSnackBar(context, l10n.selectDestinationAccount, isError: true);
      return;
    }
    if (_selectedFromAccountId == _selectedToAccountId) {
      KuberHaptics.reject();
      showKuberSnackBar(context, l10n.accountsMustDiffer, isError: true);
      return;
    }

    final notes = _notesController.text.trim().isEmpty
        ? null
        : _notesController.text.trim();

    try {
      if (_isEditing) {
        await ref
            .read(transactionListProvider.notifier)
            .updateTransfer(
              id: widget.transaction!.id,
              fromAccountId: _selectedFromAccountId.toString(),
              toAccountId: _selectedToAccountId.toString(),
              amount: amount,
              createdAt: _selectedDate,
              notes: notes,
              tagIds: _initialTagIds != null &&
                      _initialTagIds!.length == _selectedTags.length &&
                      _initialTagIds!.containsAll(_selectedTags.map((t) => t.id))
                  ? null
                  : _selectedTags.map((tag) => tag.id).toList(),
            );
      } else {
        await ref
            .read(transactionListProvider.notifier)
            .saveTransfer(
              fromAccountId: _selectedFromAccountId.toString(),
              toAccountId: _selectedToAccountId.toString(),
              amount: amount,
              createdAt: _selectedDate,
              notes: notes,
              tagIds: _selectedTags.map((tag) => tag.id).toList(),
            );
      }
    } catch (e) {
      if (mounted) {
        showKuberSnackBar(context, l10n.failedToSave('$e'), isError: true);
      }
      return;
    }

    if (!mounted) return;

    KuberHaptics.confirm();
    if (keepOpen && !_isEditing) {
      _resetForAnother(l10n.addAnotherPrompt);
      return;
    }

    context.pop();
    showKuberSnackBar(
      context,
      _isEditing ? l10n.transferUpdated : l10n.transferSaved,
    );
  }

  // ── Attachments ──────────────────────────────────────────────────────────

  void _removeAttachment(String path) {
    setState(() {
      if (_pendingAttachments.contains(path)) {
        _pendingAttachments.remove(path);
      } else {
        _removedAttachments.add(path);
      }
    });
  }

  Future<void> _saveAttachments(int transactionId) async {
    final attachmentService = ref.read(attachmentServiceProvider);

    // Delete removed attachments
    for (final path in _removedAttachments) {
      await attachmentService.deleteAttachment(path);
    }

    // Copy pending attachments
    final savedPaths = <String>[];
    final existingCount = _attachmentPaths
        .where((p) => !_removedAttachments.contains(p))
        .length;
    for (int i = 0; i < _pendingAttachments.length; i++) {
      final saved = await attachmentService.saveAttachment(
        transactionId,
        _pendingAttachments[i],
        existingCount + i,
      );
      savedPaths.add(saved);
    }

    // Build final attachment list
    final finalPaths = [
      ..._attachmentPaths.where((p) => !_removedAttachments.contains(p)),
      ...savedPaths,
    ];

    // Update the transaction with attachment paths
    final allTxns = await ref.read(transactionListProvider.future);
    final txn = allTxns.firstWhereOrNull((t) => t.id == transactionId);
    if (txn != null) {
      txn.attachmentPaths = finalPaths;
      await ref.read(transactionListProvider.notifier).updateTransaction(txn);
    }
  }
}

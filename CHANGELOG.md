# Changelog

## 7.1.1+73

### New

- **Pro feature guides:** on the Kuber Pro page, tap any row in "What you get
  with Pro" to see what that feature does, with a "Take me there" button
  that opens it. Works on every plan; free users see the feature as it works
  for them today.
- **Shake to add vibration strength** (Settings, Shortcuts): choose Off,
  Light, Medium or Strong. Picking a level lets you feel it. Medium is the
  new default.
- **More search finds more:** custom dashboards (tap to open that dashboard),
  budgets, saved calculations, bill splits, themes, home screen widgets and
  the text inside your notes.
- **Custom dashboards** join Signature tools on the welcome pages, with their
  own little animation.

### Improved

- Shake to add now gives a real vibration you can feel, instead of a faint
  tap.
- The Upcoming events card on Home has "View all", like Quick add. The
  Upcoming events home screen widget says "View all" too.
- History search uses the same search field as More search, with a tick
  button to search. The field and the button change over smoothly.
- Search in bottom sheets (category, account, tag, currency, language, icon
  and people pickers, and the currency converter) uses the same search field
  as More search.
- Buttons morph into a squircle while pressed at every motion level, not
  only Expressive.
- Every card, row and button now gives the same tap feedback as History,
  including Accounts, SMS import, Advanced Analytics, custom dashboards and
  More search.
- The buttons at the bottom of About now look like Settings rows.
- The welcome page buttons now use the same buttons as the rest of the app.
- Bar charts have the same small rounding at the top and bottom of each bar,
  and thin bars stay square instead of turning into pills. This includes the
  Trends home screen widget.

### Fixed

- Shake to add vibration was too weak to notice on many phones.
- The buttons at the bottom of About showed no tap feedback.
- Search text in History was not centred in its field.
- Searching in the category, account and tag pickers no longer hides the
  search field behind the keyboard.
- On History, back now closes an open search (after closing the keyboard)
  instead of leaving the page.

## 7.1.0+72

### New

- **Add transaction:** the name is now optional. Leave it empty and Kuber
  shows the category, or "From → To" for a transfer, wherever the name would
  appear.
- **Configure add transaction** (Settings, or the menu on Add transaction):
  choose what a suggestion fills in (amount, category, account, note, tags)
  and edit, reset or hide the quick amount chips. Chips can add or subtract.
- New icons on the Expense, Income and Transfer selector.
- **New CSV import:** see a preview before anything is saved (rows, date
  range, possible duplicates, and every account with its type, which you can
  change or match to an account you already have), live progress, and a
  result that says why each row failed. Download the failed rows, fix them
  and import only those.
- CSV export, import and the template have a new `account_type` column, so
  credit cards, wallets and cash come back as the right kind of account.
- **Linked transactions:** a transaction that belongs to a loan, a lent or
  borrowed entry, or an investment shows "Part of ..." with a button to open
  it there. Amount, date, account and type are changed from that item, so
  the two always match. Note, tags and attachments stay editable.
- **Voice add** is always in the + long-press menu. If the microphone is off,
  Kuber asks for it or lets you type instead. While it listens it shows
  examples of what to say, and "Learn how to use it" opens the Quick Add
  guide.
- **Shake to add** (Settings, Shortcuts, off by default): shake your phone on
  any screen to open Add transaction, with a short vibration. Android only;
  it needs no permission and is listed on the Permissions screen.
- **Data** (backup, import, export) can be added to the bottom bar shortcuts.
  New installs and anyone who never changed their shortcuts get it by default.
- **Home screen widgets, redesigned:** every widget is resizable, uses your
  theme, your wallpaper colours (Android 12 and later), light or dark, and
  has its own settings for background, hidden amounts and what it shows.
- **Six new widgets:** Ask Kuber bar, Voice add, Quick add, Today's spending,
  Lent and borrowed, and a Spending calendar.
- Widgets update as soon as your data changes, and once at midnight for the
  ones that show today.
- About has a Changelog link.

### Improved

- The same tap ripple on every card, row, menu item and chip.
- Importing a large CSV is much faster and the app stays responsive.
- Pro trial tips now appear in the Home suggestion card, one at a time, and
  can be dismissed there. The Kuber Pro button on Home always opens the Pro
  page; during the trial it has "Explore Pro features".
- Home balance card: the comparison now reads "Spent ₹X more than last
  month", and when it is too long for the line it scrolls slowly instead of
  being cut off.
- When opened straight from a widget or shortcut, Add transaction shows
  placeholders in Category and Account for a moment and fades the values in,
  instead of a loading sign.
- Theme settings: removed the extra line under Pure black in System mode.
- Possible duplicates are matched one for one, so two real teas on the same
  day are never both skipped.

### Fixed

- Tags on transfers were lost when saving, editing or deleting a transfer.
  They now survive save, edit, duplicate, CSV and backup.
- CSV import could merge separate transfers into one, so they disappeared
  from History. Every transfer now keeps its own pair.
- CSV import saved unreadable dates as today and dropped rows without a
  reason. Every row is now imported, skipped as a duplicate, or listed with
  the reason it failed.
- An account named like "cred IndusInd" was imported as a bank account
  instead of a credit card.
- Editing a lent or borrowed transaction from History no longer leaves the
  ledger entry out of date.

## 7.0.0+71

### New

- **Try Kuber Pro free for 14 days.** New users get it when setup ends;
  existing free users can claim it once from Home or the Kuber Pro page. No
  payment, nothing to cancel. When it ends, your data stays and Pro features
  go back to their free limits.
- During the trial: "Pro trial · N days left" on Home, a "Try Kuber Pro"
  checklist that ticks itself as you use each feature, one tip at a time, and
  reminders 3 days before and on the last day.
- **New Income & expense chart** on Home and Analytics. One column per month:
  the higher of income and expense sits on top, so green on top means you
  saved and red means you overspent. Tap or long-press a month for the details, and switch between Bar and Line and
  between the last 7 days, 6 months or a year.
- **Home balance card:** tap income or expense to see that month's total and
  how it compares with last month. Tap again, or anywhere else, to go back.
- **Custom dashboards** (was Advanced History): build pages of charts and
  lists from any search, save them and open them from History. Monthly charts
  use the new chart.
- **Motion:** buttons, cards, lists, sheets and charts move smoothly. Pick
  Auto, Expressive, Subtle or Off in Settings, Look and feel, Motion. Gentle
  vibration for toggles and long presses can be turned on there too.
- **Floating header:** as you scroll, the header turns into a slim pill that
  floats at the top, with the same buttons, and goes back to normal at the
  top of the page. Forms work the same way, and Save stays at the bottom.
  In Settings, Look and feel, Floating header, choose when the pill shows:
  always, when scrolling up, or when scrolling stops. Turn it off to let the
  header scroll away with the page.
- **Quick navigation:** tap a page title, or long-press back, to see how you
  got here as a tree and jump to any earlier page.
- Loans that grow in parts: add each part as the bank pays it out, and pick
  the account it reached. Interest is charged only on what has been released.
- Interest before EMIs: pay it every month or let the bank add it to the loan.
  Kuber works it out day by day, the way banks do.
- Add to loan: record more money released, charges or unpaid interest.
- Loans can count interest by days, like most banks: each EMI's interest is
  for the actual days since the last one. New loans use it; an existing loan
  can switch from its menu, with a preview of the new end date and total
  interest first. EMIs you've already recorded don't change.
- Upcoming events has a Calendar: every bill, EMI, SIP, FD maturity, reminder,
  card due date and money lent or borrowed on a month grid. Tap a day for its
  list, long-press a day to add a reminder.
- A new first page: pick your language, restore a backup or import a CSV, and
  watch the progress as it runs.
- Search in More finds settings, accounts, categories, tags, money plans,
  people, card names, note titles and tools. Recent searches stay on your
  phone.
- Answers to common questions on the Kuber Pro page.
- New themes: Saffron, Sky and Ruby. New theme options: Expressive colours
  (tinted backgrounds, or turn it off for clean white and grey) and Pure black
  for dark mode on every theme.
- Every world currency, with search and an option to show the currency code
  instead of the symbol.
- Recurring transactions can repeat quarterly, every 6 months, or on any
  custom schedule like every 2 weeks.
- Loans, investments and recurring payments got a big upgrade: what you still
  owe and the interest in every EMI, value, gains and XIRR for investments,
  FDs that work out their own value every day.
- Join the Kuber community on Telegram from About or Feedback.
- Kuber Cards, Notes and Reminders can have their own icon in your app drawer.

### Improved

- Transactions recorded by a loan EMI, an investment or a recurring payment
  say "Auto-recorded from loans / investments / recurring", with a link to the
  source right under it.
- Kuber is smaller and works fully offline, including the fonts for every
  language.
- Custom dashboards scroll, sort and change charts much faster with years of
  transactions, and keep your place in the list.
- Settings is a short list of groups that show your current values, and More
  keeps only what you use most. Notifications has its own page and matches
  your phone's notification categories.
- Recurring transactions, EMIs, SIPs and backups run in the background, even
  if you close the app, and show a phone notification when they're recorded.
- Your chosen currency shows everywhere: accounts, budgets, charts,
  notifications and widgets.
- Tapping a notification opens the related page and item.
- Ask Kuber can explain Accounts and Kuber Cards, what's free, what's in Pro
  and each limit.
- Kuber Pro shows when your plan renews, or when it expires if you cancelled.
- Welcome is one page shorter, and the app opens straight to Home.
- The app lock and the Kuber Cards biometric are separate settings.
- Dev Tools (once unlocked) and Permissions are in Settings, under About.
- Every row in More and Settings has the same tinted icon. Clearer selected
  options in every theme, including Pure black.
- Calculators can fill in from your loans and investments.
- The "Enjoying Kuber?" sheet shows the Kuber app icon.

### Fixed

- The Income & expense chart no longer repeats or cuts off the first and last
  month labels in Line mode.
- Restoring a backup no longer drops your Kuber Pro plan until the next check
  with Google Play.
- A crash when Horizontal swipe was set to row actions.
- Settings could say notifications were Off after you allowed them.
- Close loan did nothing; deleting a loan, investment or recurring payment,
  and Skip next or Pause, did not always refresh the screen.
- A loan with the bank's rounded EMI showed one extra tiny EMI at the end.
- View EMI schedule crashed for loans from demo data.
- Editing a loan could clear numbers you didn't change.
- The bottom bar fits on small screens with large text.

## 5.1.0+53 — Kuber Pro launch

Kuber Pro is here. Unlock SMS Import, Advanced Analytics, unlimited Kuber Notes
and Cards, Reminders, automatic backups, Multi-currency, and custom accent
themes. Start with a 14-day free trial on the yearly plan, or go Lifetime once.

- Pro gating is now live across all 9 gated features. Kuber Signature theme
  stays free in light and dark; the other accent families are Pro.
- Restore purchases and Google Play promo-code redemption from Settings.
- Launch offers configured in Play Console are surfaced and applied
  automatically on the yearly plan.
- No account, no cloud. Cancel anytime through Google Play.

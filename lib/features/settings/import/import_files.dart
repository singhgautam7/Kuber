import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';

import '../../../core/services/save_file_service.dart';

/// Saves [csv] with the same save logic every export uses (`saveUserFile`,
/// the system "Save to" picker). UTF-8 with a BOM so Excel and Sheets read
/// ₹ and regional scripts correctly; the importer strips the BOM again.
Future<SaveFileResult> saveCsvFile(
  BuildContext context, {
  required String csv,
  required String fileName,
  String? dialogTitle,
}) =>
    saveUserFile(
      context,
      bytes: Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode(csv)]),
      fileName: fileName,
      extensions: const ['csv'],
      dialogTitle: dialogTitle,
    );

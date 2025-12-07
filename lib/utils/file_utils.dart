import 'package:flutter/material.dart';

class FileUtils {
  static IconData getFileIcon(String extension) {
    switch (extension.toLowerCase()) {
      case 'txt':
        return Icons.description;
      case 'csv':
        return Icons.table_chart;
      case 'xml':
        return Icons.code;
      case 'xlsx':
        return Icons.grid_on;
      default:
        return Icons.insert_drive_file;
    }
  }

  static Color getFileColor(String extension) {
    switch (extension.toLowerCase()) {
      case 'txt':
        return Colors.blue;
      case 'csv':
        return Colors.green;
      case 'xml':
        return Colors.orange;
      case 'xlsx':
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }

  static Color getDataTypeColor(String dataType) {
    switch (dataType.toLowerCase()) {
      case 'number':
        return Colors.green.shade600;
      case 'text':
        return Colors.blue.shade600;
      case 'date':
        return Colors.purple.shade600;
      case 'text-number':
        return Colors.amber.shade700;
      default:
        return Colors.grey.shade600;
    }
  }

  static String getDataTypeLabel(String dataType) {
    switch (dataType.toLowerCase()) {
      case 'number':
        return '123';
      case 'text':
        return 'ABC';
      case 'date':
        return 'CAL';
      case 'text-number':
        return 'A1';
      default:
        return '?';
    }
  }

  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  static String formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
    );
  }
}

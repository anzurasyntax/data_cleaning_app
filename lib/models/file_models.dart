class FileData {
  final int id;
  final String originalName;
  final String fileType;
  final String fullPath;
  final String mimeType;
  final int fileSize;

  FileData({
    required this.id,
    required this.originalName,
    required this.fileType,
    required this.fullPath,
    required this.mimeType,
    required this.fileSize,
  });

  factory FileData.fromJson(Map<String, dynamic> json) => FileData(
    id: json['id'] as int,
    originalName: json['original_name'] as String,
    fileType: json['file_type'] as String,
    fullPath: json['full_path'] as String,
    mimeType: json['mime_type'] as String,
    fileSize: json['file_size'] as int,
  );
}

class FileDetailData {
  final FileInfo file;
  final ResultInfo result;

  FileDetailData({required this.file, required this.result});

  factory FileDetailData.fromJson(Map<String, dynamic> json) => FileDetailData(
    file: FileInfo.fromJson(json['file']),
    result: ResultInfo.fromJson(json['result']),
  );
}

class FileInfo {
  final int id;
  final String name;
  final String type;
  final String path;
  final String fullUrl;

  FileInfo({
    required this.id,
    required this.name,
    required this.type,
    required this.path,
    required this.fullUrl,
  });

  factory FileInfo.fromJson(Map<String, dynamic> json) => FileInfo(
    id: json['id'] as int,
    name: json['name'] as String,
    type: json['type'] as String,
    path: json['path'] as String,
    fullUrl: json['full_url'] as String,
  );
}

class ResultInfo {
  final int rows;
  final int columns;
  final List<String> columnsList;
  final Map<String, ColumnStat> columnStats;
  final int totalDuplicateRows;
  final List<Map<String, dynamic>> data;

  ResultInfo({
    required this.rows,
    required this.columns,
    required this.columnsList,
    required this.columnStats,
    required this.totalDuplicateRows,
    required this.data,
  });

  factory ResultInfo.fromJson(Map<String, dynamic> json) {
    final columnStatsJson = json['column_stats'] as Map<String, dynamic>;
    final columnStats = <String, ColumnStat>{};
    columnStatsJson.forEach((key, value) {
      columnStats[key] = ColumnStat.fromJson(value as Map<String, dynamic>);
    });

    return ResultInfo(
      rows: json['rows'] as int,
      columns: json['columns'] as int,
      columnsList: List<String>.from(json['columns_list'] as List),
      columnStats: columnStats,
      totalDuplicateRows: json['total_duplicate_rows'] as int,
      data: List<Map<String, dynamic>>.from(
        (json['data'] as List).map((e) => Map<String, dynamic>.from(e)),
      ),
    );
  }
}

class ColumnStat {
  final int? emptyCount;
  final double? emptyPercentage;
  final int? duplicateCount;
  final String? dataType;
  final int? uniqueValues;

  ColumnStat({
    this.emptyCount,
    this.emptyPercentage,
    this.duplicateCount,
    this.dataType,
    this.uniqueValues,
  });

  factory ColumnStat.fromJson(Map<String, dynamic> json) => ColumnStat(
    emptyCount: json['empty_count'] as int?,
    emptyPercentage: (json['empty_percentage'] as num?)?.toDouble(),
    duplicateCount: json['duplicate_count'] as int?,
    dataType: json['data_type'] as String?,
    uniqueValues: json['unique_values'] as int?,
  );
}
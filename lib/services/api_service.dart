import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:file_selector/file_selector.dart';
import '../config/api_config.dart';
import '../models/file_models.dart';

class ApiService {
  static Future<bool> uploadFile(String fileType, XFile file) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}${ApiConfig.uploadEndpoint}');
    var request = http.MultipartRequest('POST', uri);
    request.fields['file_type'] = fileType;
    request.files.add(
      await http.MultipartFile.fromPath('file', file.path, filename: file.name),
    );

    final response = await request.send();
    return response.statusCode == 200 || response.statusCode == 302;
  }

  static Future<List<FileData>> fetchFiles() async {
    final uri = Uri.parse('${ApiConfig.baseUrl}${ApiConfig.filesEndpoint}');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List<dynamic> dataList = jsonData['data'];
      return dataList.map((json) => FileData.fromJson(json)).toList();
    }
    throw Exception('Failed to load files: ${response.statusCode}');
  }

  static Future<FileDetailData> fetchFileDetail(int fileId) async {
    final uri = Uri.parse(
      '${ApiConfig.baseUrl}${ApiConfig.fileDetailEndpoint(fileId)}',
    );
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return FileDetailData.fromJson(jsonData['data']);
    }
    throw Exception('Failed to load file: ${response.statusCode}');
  }
}

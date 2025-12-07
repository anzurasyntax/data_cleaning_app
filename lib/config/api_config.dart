class ApiConfig {
  static const String baseUrl = 'http://192.168.100.20:7000';
  static const String uploadEndpoint = '/api/files/upload';
  static const String filesEndpoint = '/api/files';
  static String fileDetailEndpoint(int id) => '/api/file/$id';
}

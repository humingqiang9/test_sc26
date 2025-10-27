import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 导入http包来发起网络请求
    // 注意：在实际项目中需要在pubspec.yaml中添加 http: ^x.x.x 依赖
    print('开始获取网络数据 from: $url');
    
    // 发起HTTP请求获取网络数据
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 成功获取数据
      final data = jsonDecode(response.body);
      // 添加状态和时间戳信息
      final resultData = {
        'status': 'success',
        'data': data,
        'timestamp': DateTime.now().toIso8601String(),
        'url': url,
      };
      
      print('成功获取网络数据，状态码: ${response.statusCode}');
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = 'output/$randomFileName.dart';
    
    // 确保输出目录存在
    Directory outputDir = Directory('output');
    if (!await outputDir.exists()) {
      await outputDir.create();
    }
    
    // 将数据转换为Dart代码格式
    String dartCode = _convertDataToDartCode(resultData);
    
    // 写入文件
    File file = File(filePath);
    await file.writeAsString(dartCode);
    
    print('数据已保存到: $filePath');
    return filePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  StringBuffer buffer = StringBuffer();
  
  for (int i = 0; i < 10; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return 'data_${buffer.toString()}';
}

/// 将数据转换为Dart代码格式
String _convertDataToDartCode(Map<String, dynamic> data) {
  String jsonData = jsonEncode(data, toEncodable: (dynamic obj) => obj.toString());
  return '''// Generated Dart file with network data
// Created at: ${DateTime.now().toIso8601String()}

/// 网络数据模型
class NetworkData {
  final Map<String, dynamic> rawData;
  
  NetworkData(this.rawData);
  
  /// 原始JSON数据
  String get json => ''' + '''r\'''
 + jsonData + 
 '''\''';
  
  /// 获取数据
  dynamic get(String key) => rawData[key];
  
  /// 检查是否包含键
  bool has(String key) => rawData.containsKey(key);
}

void main() {
  var networkData = NetworkData($jsonData);
  print('网络数据已加载');
  print('状态: \${networkData.get('status')}');
  print('数据: \${networkData.get('data')}');
}
''';
}

/// 使用示例
void main() async {
  try {
    String savedFilePath = await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
    print('文件保存成功: $savedFilePath');
  } catch (e) {
    print('操作失败: $e');
  }
}
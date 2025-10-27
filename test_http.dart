import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:http/http.dart' as http;

/// 使用http包的版本
Future<String> fetchAndSaveNetworkDataWithHttp(String url) async {
  final response = await http.get(Uri.parse(url));
  
  if (response.statusCode == 200) {
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    final file = File('/workspace/$randomFileName');
    await file.writeAsString(response.body);
    
    print('数据已保存到: $randomFileName');
    return randomFileName;
  } else {
    throw Exception('请求失败，状态码: ${response.statusCode}');
  }
}

void main() async {
  try {
    final fileName = await fetchAndSaveNetworkDataWithHttp('https://httpbin.org/user-agent');
    print('使用http包获取数据并保存到文件: $fileName');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}
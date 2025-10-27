import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 这里使用HttpClient来模拟网络请求
    final client = HttpClient();
    client.connectionTimeout = Duration(seconds: 10); // 设置连接超时
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    if (response.statusCode != 200) {
      client.close();
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    
    // 将数据写入随机命名的.dart文件
    final file = File('/workspace/$randomFileName');
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 使用http包的版本（需要先添加依赖）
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

/// 示例使用方法
void main() async {
  // 示例：获取JSONPlaceholder的API数据并保存
  try {
    // 使用示例URL获取一些数据 - 尝试一个更可靠的API
    final fileName = await fetchAndSaveNetworkData('https://httpbin.org/get');
    print('成功获取数据并保存到文件: $fileName');
    
    // 也可以尝试使用http包的版本
    final fileName2 = await fetchAndSaveNetworkDataWithHttp('https://httpbin.org/headers');
    print('使用http包获取数据并保存到文件: $fileName2');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}
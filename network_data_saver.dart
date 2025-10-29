import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包发送GET请求
    http.Response response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      String responseBody = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 创建文件并写入数据
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('成功获取数据并保存到: $randomFileName');
      print('文件大小: ${responseBody.length} 字符');
      
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${DateTime.now().millisecondsSinceEpoch}_$randomString.dart';
}

/// 主函数示例
void main() async {
  // 示例：获取一个JSON API的数据并保存
  try {
    // 这里使用一个示例API，实际使用时请替换为真实URL
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String fileName = await fetchAndSaveNetworkData(url);
    print('操作完成，文件已保存为: $fileName');
  } catch (e) {
    print('主函数执行出错: $e');
  }
}
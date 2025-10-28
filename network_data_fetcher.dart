import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// 
/// [url] - 要获取数据的网络地址
/// [directory] - 保存文件的目录路径，默认为当前目录
/// 返回生成的文件路径
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    // 导入http包获取网络数据
    HttpClient client = HttpClient();
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '$directory/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String fileName = 'data_';
  
  // 生成10位随机字符作为文件名
  for (int i = 0; i < 10; i++) {
    fileName += chars[random.nextInt(chars.length)];
  }
  
  return fileName;
}

/// 示例使用函数
Future<void> example() async {
  try {
    // 示例：获取一个公开API的数据并保存
    String url = 'https://httpbin.org/get?test=hello';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('文件已保存至: $savedFilePath');
  } catch (e) {
    print('示例执行失败: $e');
  }
}

void main() async {
  await example();
}
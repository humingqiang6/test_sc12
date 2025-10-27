import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 实际的网络请求
    var response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      String data = response.body;
      print('数据获取成功，长度: ${data.length} 字符');
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '/workspace/$randomFileName.dart';
      
      // 创建文件并写入数据
      File file = File(filePath);
      await file.writeAsString(data);
      
      print('数据已保存到: $filePath');
      
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return 'data_$randomString';
}

/// 使用示例
void main() async {
  try {
    String filePath = await fetchAndSaveNetworkData('https://api.example.com/data');
    print('文件创建成功: $filePath');
    
    // 验证文件内容
    File file = File(filePath);
    String content = await file.readAsString();
    print('文件内容预览:');
    print(content.substring(0, min(100, content.length)));
    if (content.length > 100) print('...');
  } catch (e) {
    print('执行失败: $e');
  }
}
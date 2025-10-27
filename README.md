# 过滤偶数并保存到文件

这个JavaScript函数可以过滤数组中的偶数，并将结果保存到一个随机命名的JSON文件中。

## 功能特点

- 过滤数组中的所有偶数
- 将结果保存为JSON格式的文件
- 文件名包含时间戳和随机数，确保唯一性
- 包含错误处理和输入验证
- 支持自定义保存目录

## 使用方法

```javascript
const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

// 基本用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath = filterAndSaveEvenNumbers(numbers);
// 输出偶数: [2, 4, 6, 8, 10]

// 指定保存目录
const customPath = filterAndSaveEvenNumbers(numbers, '/workspace');
```

## 函数参数

- `array`: 要过滤的数字数组
- `directory` (可选): 保存文件的目录，默认为 '/workspace'

## 返回值

返回保存文件的完整路径。

## 错误处理

- 如果输入不是数组，将抛出错误
- 如果数组中包含非数字元素，将显示警告并跳过该元素
- 文件写入失败时会抛出错误
# 偶数过滤器

这个JavaScript函数可以过滤数组中的偶数并将其保存到随机命名的文件中。

## 功能

- 过滤输入数组中的所有偶数
- 将结果保存到随机命名的JSON文件中
- 文件名格式: `even_numbers_[时间戳]_[随机数].json`
- 包含原始数组、偶数数组和偶数个数信息

## 使用方法

```javascript
const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

// 基本用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath = filterAndSaveEvenNumbers(numbers);

// 指定输出目录
const filePath2 = filterAndSaveEvenNumbers(numbers, '/workspace');
```

## 输出文件格式

生成的JSON文件包含以下字段：

- `originalArray`: 原始输入数组
- `evenNumbers`: 过滤后的偶数数组
- `count`: 偶数的个数

## 示例

输入: `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]`
输出: `[2, 4, 6, 8, 10]`
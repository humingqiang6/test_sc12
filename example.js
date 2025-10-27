const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

// 示例1: 基本用法
const numbers1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath1 = filterAndSaveEvenNumbers(numbers1);

// 示例2: 指定输出目录
const numbers2 = [11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 25, 30, 35, 40];
const filePath2 = filterAndSaveEvenNumbers(numbers2, '/workspace');

console.log('文件已保存到:', filePath1);
console.log('文件已保存到:', filePath2);
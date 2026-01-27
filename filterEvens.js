/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} numbers - 要过滤的数字数组
 * @returns {Promise<string>} 返回生成的文件名
 */
async function filterEvensAndSave(numbers) {
  // 检查输入是否有效
  if (!Array.isArray(numbers)) {
    throw new Error('输入必须是一个数组');
  }
  
  // 过滤出偶数
  const evenNumbers = numbers.filter(num => num % 2 === 0);
  
  // 生成随机文件名（使用时间戳和随机数）
  const timestamp = Date.now();
  const randomNum = Math.floor(Math.random() * 10000);
  const fileName = `even_numbers_${timestamp}_${randomNum}.txt`;
  
  // 使用Node.js的fs模块写入文件
  try {
    const fs = require('fs').promises;
    
    // 将偶数转换为字符串格式
    const content = evenNumbers.join('\n');
    
    // 写入文件
    await fs.writeFile(fileName, content, 'utf8');
    
    console.log(`成功将 ${evenNumbers.length} 个偶数保存到文件: ${fileName}`);
    return fileName;
  } catch (error) {
    console.error('写入文件时出错:', error.message);
    throw error;
  }
}

// 使用示例
if (require.main === module) {
  const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
  
  filterEvensAndSave(testArray)
    .then(fileName => {
      console.log(`文件已创建: ${fileName}`);
    })
    .catch(error => {
      console.error('执行失败:', error);
    });
}

module.exports = filterEvensAndSave;
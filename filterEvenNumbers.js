/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} [directory='/workspace'] - 保存文件的目录
 * @returns {string} 返回保存文件的路径
 */
function filterAndSaveEvenNumbers(array, directory = '/workspace') {
  // 验证输入参数
  if (!Array.isArray(array)) {
    throw new Error('第一个参数必须是数组');
  }
  
  // 过滤出偶数
  const evenNumbers = array.filter(num => {
    // 检查是否为数字
    if (typeof num !== 'number' || isNaN(num)) {
      console.warn(`警告: ${num} 不是有效数字，已跳过`);
      return false;
    }
    return num % 2 === 0;
  });
  
  // 生成随机文件名
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 1000000)}.json`;
  const filePath = `${directory}/${randomFileName}`;
  
  // 将偶数数组转换为JSON字符串
  const jsonData = JSON.stringify(evenNumbers, null, 2);
  
  // 使用Node.js的fs模块写入文件
  const fs = require('fs');
  try {
    fs.writeFileSync(filePath, jsonData);
    console.log(`偶数已过滤并保存到: ${filePath}`);
    console.log(`偶数数组: [${evenNumbers.join(', ')}]`);
    console.log(`共找到 ${evenNumbers.length} 个偶数`);
  } catch (error) {
    console.error(`写入文件时出错: ${error.message}`);
    throw error;
  }
  
  return filePath;
}

// 示例使用
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
const savedFilePath = filterAndSaveEvenNumbers(testArray);

module.exports = { filterAndSaveEvenNumbers };
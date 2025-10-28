const fs = require('fs');

// Функция суммы
const sumFunctionCode = `function sum(a, b) {
    return a + b;
}

module.exports = sum;`;

// Генерация случайного имени файла
const randomFileName = `/workspace/sum_${Math.random().toString(36).substring(2, 10)}.js`;

// Запись кода в файл со случайным именем
fs.writeFileSync(randomFileName, sumFunctionCode);

console.log(`Файл создан: ${randomFileName}`);
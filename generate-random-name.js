const { v4: uuidv4 } = require('uuid');

// Generate a random name for the Vue component
const randomName = `LoginForm_${uuidv4().substring(0, 8)}.vue`;
console.log(randomName);
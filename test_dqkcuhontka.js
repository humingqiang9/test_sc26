const assert = require('assert');
const addNumbers = require('./addNumbers');

describe('addNumbers function', function() {
  it('should add two positive numbers correctly', function() {
    const result = addNumbers(2, 3);
    assert.strictEqual(result, 5);
  });

  it('should add two negative numbers correctly', function() {
    const result = addNumbers(-2, -3);
    assert.strictEqual(result, -5);
  });

  it('should add a positive and a negative number correctly', function() {
    const result = addNumbers(5, -3);
    assert.strictEqual(result, 2);
  });

  it('should handle decimal numbers correctly', function() {
    const result = addNumbers(2.5, 3.7);
    assert.strictEqual(result, 6.2);
  });

  it('should throw an error when first argument is not a number', function() {
    assert.throws(() => {
      addNumbers('not a number', 5);
    }, Error);
  });

  it('should throw an error when second argument is not a number', function() {
    assert.throws(() => {
      addNumbers(5, 'not a number');
    }, Error);
  });

  it('should throw an error when both arguments are not numbers', function() {
    assert.throws(() => {
      addNumbers('not a number', 'also not a number');
    }, Error);
  });
});
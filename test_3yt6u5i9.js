const { expect } = require('chai');
const { addNumbers } = require('./sampleFunction');

describe('addNumbers function', function() {
    it('should add two positive numbers correctly', function() {
        const result = addNumbers(2, 3);
        expect(result).to.equal(5);
    });

    it('should add two negative numbers correctly', function() {
        const result = addNumbers(-2, -3);
        expect(result).to.equal(-5);
    });

    it('should add a positive and a negative number correctly', function() {
        const result = addNumbers(5, -3);
        expect(result).to.equal(2);
    });

    it('should handle zero correctly', function() {
        const result = addNumbers(0, 5);
        expect(result).to.equal(5);
    });
});
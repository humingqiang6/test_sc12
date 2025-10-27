const { expect } = require('chai');
const { addNumbers } = require('./testFunction');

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

    it('should add zero to a number correctly', function() {
        const result = addNumbers(7, 0);
        expect(result).to.equal(7);
    });

    it('should handle decimal numbers correctly', function() {
        const result = addNumbers(2.5, 3.7);
        expect(result).to.equal(6.2);
    });
});
const { expect } = require('chai');
const { addNumbers, squareNumber } = require('./math_functions');

describe('Math Functions', function() {
    describe('addNumbers', function() {
        it('should add two positive numbers correctly', function() {
            const result = addNumbers(2, 3);
            expect(result).to.equal(5);
        });

        it('should add two negative numbers correctly', function() {
            const result = addNumbers(-2, -3);
            expect(result).to.equal(-5);
        });

        it('should add a positive and negative number correctly', function() {
            const result = addNumbers(5, -3);
            expect(result).to.equal(2);
        });

        it('should throw an error when first argument is not a number', function() {
            expect(() => addNumbers('2', 3)).to.throw('Both arguments must be numbers');
        });

        it('should throw an error when second argument is not a number', function() {
            expect(() => addNumbers(2, '3')).to.throw('Both arguments must be numbers');
        });
    });

    describe('squareNumber', function() {
        it('should square a positive number correctly', function() {
            const result = squareNumber(4);
            expect(result).to.equal(16);
        });

        it('should square a negative number correctly', function() {
            const result = squareNumber(-3);
            expect(result).to.equal(9);
        });

        it('should square zero correctly', function() {
            const result = squareNumber(0);
            expect(result).to.equal(0);
        });

        it('should throw an error when argument is not a number', function() {
            expect(() => squareNumber('4')).to.throw('Argument must be a number');
        });
    });
});
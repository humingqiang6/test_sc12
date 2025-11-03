import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;

// Simple Calculator class for demonstration
class Calculator {
    public int add(int a, int b) {
        return a + b;
    }
}

public class test_calculator_add_k2p8v9 {
    
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3), "2 + 3 should equal 5");
        
        // Test with zero
        assertEquals(7, calculator.add(7, 0), "7 + 0 should equal 7");
        assertEquals(4, calculator.add(0, 4), "0 + 4 should equal 4");
        
        // Test with negative numbers
        assertEquals(-1, calculator.add(-3, 2), "-3 + 2 should equal -1");
        assertEquals(-5, calculator.add(-2, -3), "-2 + -3 should equal -5");
        
        // Test with large numbers
        assertEquals(1000000, calculator.add(500000, 500000), "500000 + 500000 should equal 1000000");
    }
}
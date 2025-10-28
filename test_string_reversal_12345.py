def reverse_string(s):
    """Function to reverse a string."""
    return s[::-1]


def test_string_reversal():
    """Pytest function to test string reversal."""
    # Test normal string
    assert reverse_string("hello") == "olleh"
    
    # Test empty string
    assert reverse_string("") == ""
    
    # Test single character
    assert reverse_string("a") == "a"
    
    # Test palindrome
    assert reverse_string("racecar") == "racecar"
    
    # Test string with spaces
    assert reverse_string("hello world") == "dlrow olleh"
    
    # Test string with numbers
    assert reverse_string("12345") == "54321"
    
    # Test special characters
    assert reverse_string("!@#$%") == "%$#@!"
    
    print("All tests passed!")


if __name__ == "__main__":
    test_string_reversal()
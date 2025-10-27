// Rust Ownership Demo
// This code demonstrates the fundamental concept of ownership in Rust

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    {
        let s = String::from("hello"); // s is owner of the string data
        println!("Value of s: {}", s);
        // s goes out of scope here and is dropped automatically
    } // s is no longer valid here

    // Example 2: Move semantics
    println!("\n=== Example 2: Move Semantics ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1's value is moved to s2, s1 is no longer valid
        // println!("Value of s1: {}", s1); // This would cause a compile error!
        println!("Value of s2: {}", s2);
    }

    // Example 3: Clone vs Move
    println!("\n=== Example 3: Clone vs Move ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // Deep copy, both s1 and s2 are valid
        println!("Value of s1: {}", s1);
        println!("Value of s2: {}", s2);
    }

    // Example 4: Ownership with functions
    println!("\n=== Example 4: Ownership with Functions ===");
    {
        let s = String::from("hello");
        println!("Before function call: {}", s);
        take_ownership(s); // s is moved to the function
        // println!("After function call: {}", s); // This would cause a compile error!

        let x = 5; // i32 is Copy type, so it behaves differently
        make_copy(x); // x is copied, not moved
        println!("After make_copy function: x = {}", x); // This works fine
    }

    // Example 5: Return values and scope
    println!("\n=== Example 5: Return Values and Scope ===");
    {
        let s1 = gives_ownership(); // Function moves its return value to s1
        let s2 = String::from("hello");
        let s3 = takes_and_gives_back(s2); // s2 is moved to function, s3 receives return value
        println!("s1: {}, s3: {}", s1, s3);
    }
}

// Function that takes ownership of a string
fn take_ownership(some_string: String) {
    println!("Value taken: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a Copy type (like i32)
fn make_copy(some_integer: i32) {
    println!("Value copied: {}", some_integer);
    // some_integer goes out of scope, but nothing special happens since i32 implements Copy
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // Return value moves to the calling function
}

// Function that takes ownership and then returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return the input string to the calling function
}
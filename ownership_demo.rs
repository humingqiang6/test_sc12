// Rust所有权概念演示

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    {
        let s = String::from("hello"); // s 获得所有权
        println!("s = {}", s);
        // s 在这里超出作用域，内存被自动释放
    } // s 超出作用域，drop函数被调用
    
    // 2. 移动语义（Move）
    println!("\n=== 移动语义示例 ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1 的所有权被移动到 s2，s1 不再有效
        
        // 下面这行会导致编译错误，因为 s1 已经不再有效
        // println!("s1 = {}", s1);
        
        println!("s2 = {}", s2); // 只有 s2 是有效的
    }
    
    // 3. 克隆（Clone）
    println!("\n=== 克隆示例 ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // 创建 s1 的深拷贝
        
        println!("s1 = {}, s2 = {}", s1, s2); // 两个变量都有效
    }
    
    // 4. 函数所有权转移
    println!("\n=== 函数所有权转移示例 ===");
    {
        let s = String::from("hello");
        takes_ownership(s); // s 的所有权被转移到函数中
        
        // s 不再有效，下面这行会导致编译错误
        // println!("s = {}", s);
        
        let x = 5;
        makes_copy(x); // i32 实现了 Copy trait，所以是复制而不是移动
        println!("x is still valid: {}", x); // x 仍然有效
    }
    
    // 5. 返回值和作用域
    println!("\n=== 返回值和作用域示例 ===");
    {
        let s1 = String::from("hello");
        let s2 = gives_ownership(s1); // s1 的所有权被移动到函数，然后返回给 s2
        println!("s2 = {}", s2);
        
        let s3 = String::from("world");
        let (s4, len) = calculate_length(s3); // s3 的所有权被移动，然后返回给 s4
        println!("The length of '{}' is {}.", s4, len);
    }
}

// 这个函数获取一个 String 的所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string 在这里超出作用域，内存被释放
}

// 这个函数获取一个 i32 值，i32 实现了 Copy trait，所以不会转移所有权
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer 在这里超出作用域，但因为它是 Copy 类型，所以只是复制
}

// 这个函数返回一个 String，所有权被转移给调用者
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // some_string 的所有权被返回给调用者
}

// 这个函数接收一个 String 并返回元组，所有权被转移
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len(); // len() 返回字符串的长度
    (s, length) // 返回所有权和长度
}
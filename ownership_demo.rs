// Rust所有权概念演示

fn main() {
    // 1. 所有权的基本概念
    println!("=== 所有权基本概念 ===");
    
    // 创建一个字符串
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // 将s1赋值给s2，此时s1的所有权被移动到s2（s1不再有效）
    let s2 = s1;  // 这里发生了"移动"，s1的所有权被转移
    // println!("s1 = {}", s1);  // 如果取消注释，这行会报错，因为s1不再有效
    println!("s2 = {}", s2);
    
    // 2. 函数中的所有权
    println!("\n=== 函数中的所有权 ===");
    
    let s3 = String::from("world");
    takes_ownership(s3);  // s3的所有权被移动到函数中
    
    // println!("{}", s3);  // 如果取消注释，这行会报错，因为s3的所有权已被移动
    let x = 5;
    makes_copy(x);  // i32是Copy类型，所以x仍然有效
    println!("x is still valid after makes_copy: {}", x);
    
    // 3. 返回值和作用域
    println!("\n=== 返回值和作用域 ===");
    
    let s4 = gives_ownership();  // 函数返回值的所有权被移动到s4
    println!("s4 = {}", s4);
    
    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5);  // s5的所有权被移动，然后返回值的所有权移动到s6
    println!("s6 = {}", s6);
    
    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 使用引用，不获取所有权
    println!("The length of '{}' is {}.", s7, len);  // s7仍然有效
    
    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 使用可变引用
    println!("After change: {}", s8);
    
    // 6. 悬垂引用示例（注释掉因为这会产生编译错误）
    // println!("\n=== 悬垂引用（演示编译错误）===");
    // let reference_to_nothing = dangle();  // 这会产生编译错误
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，其值被丢弃(drop)
}

// 函数进行复制（i32实现了Copy trait）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为是Copy类型，所以不会影响原来的值
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回值的所有权被移动到调用者
}

// 函数接收并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回所有权
}

// 使用引用（借用）而不是获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 不获取所有权，只是借用
}  // s离开作用域，但不释放引用的内存

// 修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 这个函数会产生编译错误，因为它试图返回一个悬垂引用
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s  // s离开作用域，s被释放，返回一个悬垂引用
// }

// 正确的版本应该返回String而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s  // 转移所有权而不是返回悬垂引用
}
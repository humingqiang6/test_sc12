fn main() {
    // 所有权演示

    // 1. 堆栈分配（Copy类型）
    let x = 5;
    let y = x;  // x 的值被复制给 y，x 仍然有效
    println!("x = {}, y = {}", x, y);

    // 2. 堆分配（所有权转移）
    let s1 = String::from("hello");
    let s2 = s1;  // s1 的所有权转移到 s2，s1 不再有效
    
    // 下面这行会编译错误，因为 s1 已经失去所有权
    // println!("{}", s1);
    
    println!("s2 = {}", s2);

    // 3. 函数参数的所有权传递
    let s3 = String::from("world");
    takes_ownership(s3);
    
    // s3 已经被移动到函数中，不能再使用
    // println!("{}", s3);  // 编译错误

    // 4. 返回值的所有权传递
    let s4 = gives_ownership();
    println!("s4 = {}", s4);

    // 5. 克隆数据（深拷贝）
    let s5 = String::from("clone me");
    let s6 = s5.clone();  // 创建一份完整的副本
    println!("s5 = {}, s6 = {}", s5, s6);  // s5 和 s6 都可以使用

    // 6. 引用（借用）- 不获取所有权
    let s7 = String::from("borrow me");
    let len = calculate_length(&s7);
    println!("s7 的长度是: {}", len);
    println!("s7 = {}", s7);  // s7 仍然有效，因为我们只是借用了它

    // 7. 可变引用
    let mut s8 = String::from("mutable");
    change(&mut s8);
    println!("s8 = {}", s8);

    // 8. 悬垂引用的演示（注释掉，因为会导致编译错误）
    // let reference_to_nothing = dangle();  // 这会编译失败
}

// 函数获取参数的所有权
fn takes_ownership(some_string: String) {
    println!("takes_ownership 收到: {}", some_string);
}  // some_string 在这里被销毁

// 函数返回字符串的所有权
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string  // 返回所有权
}

// 接受引用，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()
}  // s 是引用，在这里被销毁，但不影响原始数据

// 修改可变引用的内容
fn change(some_string: &mut String) {
    some_string.push_str(", changed!");
}

// 演示悬垂引用（无法编译通过）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s  // 错误：返回局部变量的引用
// }
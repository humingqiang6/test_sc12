// Определение структуры User с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

// Пример создания экземпляра структуры
fn main() {
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    println!("User created: {}, age {}", user.name, user.age);
}
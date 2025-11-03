// Rust所有权概念演示程序

fn main() {
    println!("=== Rust所有权概念演示 ===\n");

    // 1. 基本的所有权转移
    println!("1. 基本的所有权转移:");
    let s1 = String::from("Hello");
    println!("创建字符串 s1: {}", s1);

    let s2 = s1; // 所有权从s1转移到s2
    // println!("s1: {}", s1); // 这行代码会报错，因为s1的所有权已经转移
    println!("s2: {}", s2);
    println!("s1的所有权已转移给s2，s1不再有效\n");

    // 2. 函数参数的所有权
    println!("2. 函数参数的所有权:");
    let s3 = String::from("World");
    println!("在main函数中创建 s3: {}", s3);

    take_ownership(s3); // s3的所有权转移到函数中
    // println!("s3: {}", s3); // 这行代码会报错

    let x = 5; // i32是Copy类型，不会转移所有权
    println!("在main函数中创建 x: {}", x);
    make_copy(x); // x的值被复制，不是移动
    println!("调用make_copy后，x仍然有效: {}\n", x);

    // 3. 返回值的所有权
    println!("3. 返回值的所有权:");
    let s4 = gives_ownership(); // 函数返回值的所有权转移给s4
    println!("gives_ownership函数返回的值赋给 s4: {}", s4);

    let s5 = String::from("Hello");
    println!("创建 s5: {}", s5);
    let s6 = takes_and_gives_back(s5); // s5的所有权转移给函数，函数返回值的所有权转移给s6
    println!("takes_and_gives_back函数返回的值赋给 s6: {}", s6);
    println!("s5的所有权已转移\n");

    // 4. 引用和借用
    println!("4. 引用和借用:");
    let s7 = String::from("Hello, Rust");
    let len = calculate_length(&s7); // 传递s7的引用，不转移所有权
    println!("字符串 '{}' 的长度是: {}\n", s7, len);

    // 5. 可变引用
    println!("5. 可变引用:");
    let mut s8 = String::from("Hello");
    println!("修改前 s8: {}", s8);
    change(&mut s8); // 传递可变引用
    println!("修改后 s8: {}", s8);
    println!("通过可变引用修改了字符串，但没有转移所有权\n");
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("take_ownership函数接收到: {}", some_string);
    // 函数结束时，some_string被丢弃，内存被释放
}

// 函数复制值（适用于Copy类型）
fn make_copy(some_integer: i32) {
    println!("make_copy函数接收到: {}", some_integer);
    // i32实现了Copy trait，所以值被复制，而不是移动
}

// 函数返回值，转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("Hello from function");
    some_string // 返回值，所有权转移给调用者
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 接收所有权，然后返回所有权给调用者
}

// 使用引用（借用）计算长度，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len() // 通过引用访问，不获取所有权
}

// 使用可变引用修改字符串
fn change(some_string: &mut String) {
    some_string.push_str(", World!"); // 通过可变引用修改内容
}
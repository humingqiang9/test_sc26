// Rust所有权概念演示
fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    {
        let s1 = String::from("hello");  // s1拥有字符串的所有权
        let s2 = s1;  // s1的所有权转移到s2，s1不再有效
        // println!("{}", s1);  // 这行会报错，因为s1不再有效
        println!("s2: {}", s2);
    }  // s2在这里离开作用域，内存被释放

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    let len = calculate_length(s3);  // s3的所有权转移给函数
    // println!("{}", s3);  // 这行会报错，因为s3不再有效
    println!("Length: {}", len);

    // 3. 使用引用避免所有权转移
    println!("\n=== 使用引用避免所有权转移 ===");
    let s4 = String::from("Rust");
    let len2 = calculate_length_with_ref(&s4);  // 传递s4的引用，不转移所有权
    println!("s4: {}, Length: {}", s4, len2);  // s4仍然有效

    // 4. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s5 = String::from("Hello");
    println!("Before modification: {}", s5);
    change_string(&mut s5);  // 传递可变引用
    println!("After modification: {}", s5);

    // 5. 悬垂引用示例（注释掉，因为这会产生编译错误）
    println!("\n=== 悬垂引用（被阻止） ===");
    // let reference_to_nothing = dangle();  // 这会导致编译错误
    
    // 6. 所有权与克隆
    println!("\n=== 所有权与克隆 ===");
    let s6 = String::from("clone");
    let s7 = s6.clone();  // 显式克隆，创建一个新的独立副本
    println!("s6: {}, s7: {}", s6, s7);  // 两个变量都有效
}

// 函数获取所有权
fn calculate_length(s: String) -> usize {
    s.len()
}  // s离开作用域，内存被释放

// 函数使用引用，不获取所有权
fn calculate_length_with_ref(s: &String) -> usize {
    s.len()
}  // s是引用，不拥有值，所以不释放内存

// 修改可变引用
fn change_string(s: &mut String) {
    s.push_str(", world!");
}

// 尝试返回悬垂引用（这会产生编译错误）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s  // s离开作用域，s被释放，返回的引用指向无效内存
// }
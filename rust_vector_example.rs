// This is the Rust code that would accomplish the requested task
// It requires Rust and Cargo to run
//
// To run this code:
// 1. Install Rust: curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
// 2. Create a new project: cargo new vector_example && cd vector_example
// 3. Add dependencies to Cargo.toml: rand = "0.8", serde = { version = "1.0", features = ["derive"] }, serde_json = "1.0"
// 4. Replace src/main.rs with this code
// 5. Run: cargo run

use rand::Rng;
use serde::{Serialize, Deserialize};
use std::fs::File;
use std::io::Write;

#[derive(Serialize, Deserialize, Debug)]
struct VectorData {
    elements: Vec<String>,
}

fn main() {
    // Create a vector and add elements
    let mut my_vector: Vec<String> = Vec::new();
    my_vector.push("Element 1".to_string());
    my_vector.push("Element 2".to_string());
    my_vector.push("Element 3".to_string());
    my_vector.push("Element 4".to_string());
    my_vector.push("Element 5".to_string());
    
    // Display the elements
    println!("Vector elements:");
    for (i, element) in my_vector.iter().enumerate() {
        println!("  {}: {}", i, element);
    }
    
    // Create a random filename
    let mut rng = rand::thread_rng();
    let random_filename = format!("vector_data_{}.json", rng.gen::<u32>());
    
    // Create VectorData struct to serialize
    let data = VectorData {
        elements: my_vector,
    };
    
    // Serialize and save to file
    let json_data = serde_json::to_string_pretty(&data).expect("Serialization failed");
    let mut file = File::create(&random_filename).expect("File creation failed");
    file.write_all(json_data.as_bytes()).expect("Write failed");
    
    println!("Vector saved to file: {}", random_filename);
}
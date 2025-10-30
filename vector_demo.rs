use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Create a vector and add elements
    let mut my_vector = Vec::new();
    my_vector.push("Hello");
    my_vector.push("Rust");
    my_vector.push("Vector");
    my_vector.push("Demo");
    my_vector.push("!");
    
    // Print the elements
    println!("Vector elements:");
    for (i, element) in my_vector.iter().enumerate() {
        println!("  {}: {}", i, element);
    }
    
    // Generate a random filename based on current time
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("vector_output_{}.txt", since_the_epoch.as_secs());
    
    // Write the vector elements to the file
    let mut file = File::create(&random_filename)
        .expect("Unable to create file");
    
    writeln!(file, "Vector elements:").expect("Unable to write to file");
    for (i, element) in my_vector.iter().enumerate() {
        writeln!(file, "  {}: {}", i, element).expect("Unable to write to file");
    }
    
    println!("\nVector saved to file: {}", random_filename);
}
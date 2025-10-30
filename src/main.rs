use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Crear un vector y añadir elementos
    let mut vector = Vec::new();
    vector.push("Elemento 1");
    vector.push("Elemento 2");
    vector.push("Elemento 3");
    vector.push("Elemento 4");

    // Mostrar los elementos del vector
    println!("Elementos del vector:");
    for (index, item) in vector.iter().enumerate() {
        println!("{}: {}", index, item);
    }

    // Generar un nombre de archivo aleatorio basado en el tiempo
    let timestamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Error al obtener el tiempo")
        .as_secs();
    let filename = format!("vector_{}.txt", timestamp);

    // Guardar el vector en el archivo
    let mut file = File::create(&filename).expect("No se pudo crear el archivo");
    for (index, item) in vector.iter().enumerate() {
        writeln!(file, "{}: {}", index, item).expect("No se pudo escribir en el archivo");
    }

    println!("Vector guardado en el archivo: {}", filename);
}
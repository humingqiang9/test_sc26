import java.io.File
import java.util.UUID

/**
 * Фильтрует список строк по заданному предикату и сохраняет результат в файл со случайным именем.
 *
 * @param strings Список строк для фильтрации
 * @param predicate Предикат для фильтрации строк
 * @param directory Директория для сохранения файла (по умолчанию текущая директория)
 * @return Путь к созданному файлу
 */
fun filterAndSaveToFile(
    strings: List<String>,
    predicate: (String) -> Boolean,
    directory: String = "."
): String {
    // Фильтруем список строк
    val filteredList = strings.filter(predicate)
    
    // Генерируем случайное имя файла
    val randomFileName = "output_${UUID.randomUUID()}.txt"
    val filePath = File(directory, randomFileName).absolutePath
    
    // Создаем файл и записываем отфильтрованные строки
    File(filePath).writeText(filteredList.joinToString("\n"))
    
    return filePath
}

fun main() {
    // Пример использования
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry", "fig")
    
    // Фильтруем строки, содержащие букву 'a'
    val filePath = filterAndSaveToFile(strings) { it.contains('a') }
    
    println("Файл сохранен: $filePath")
    println("Содержимое файла:")
    File(filePath).readLines().forEach { println(it) }
}

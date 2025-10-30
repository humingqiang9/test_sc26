// Closure para manipular coleções em Groovy
def processCollection = { collection ->
    // Exemplo de manipulação: dobrar os números pares e manter os ímpares
    return collection.collect { item ->
        if (item instanceof Number) {
            return (item % 2 == 0) ? item * 2 : item
        } else {
            return item
        }
    }
}

// Outro exemplo de closure: filtrar elementos
def filterEvenNumbers = { collection ->
    return collection.findAll { it % 2 == 0 }
}

// Exemplo de closure: somar elementos
def sumCollection = { collection ->
    return collection.sum()
}

// Testar os closures
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println "Coleção original: $numbers"

def processed = processCollection(numbers)
println "Após processamento (dobrar pares): $processed"

def evenNumbers = filterEvenNumbers(numbers)
println "Números pares: $evenNumbers"

def total = sumCollection(numbers)
println "Soma total: $total"

// Exemplo com strings
def words = ["Groovy", "Closure", "Collection", "Manipulation"]
def wordLengths = words.collect { it.length() }
println "Tamanho das palavras: $wordLengths"

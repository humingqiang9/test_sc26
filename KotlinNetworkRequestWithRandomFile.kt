import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import kotlinx.coroutines.*

import java.io.File
import kotlin.random.Random

/**
 * 使用Kotlin协程发起网络请求，并保存到随机命名的.kt文件中
 */

// 使用Ktor客户端发起真实的网络请求
suspend fun fetchNetworkData(): String {
    val client = HttpClient()
    return try {
        val response: HttpResponse = client.get("https://httpbin.org/get") {
            headers.append("User-Agent", "Kotlin Client")
        }
        response.bodyAsText()
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
        "{'error': '${e.message}'}"
    } finally {
        client.close()
    }
}

// 生成随机文件名的函数
fun generateRandomFileName(extension: String = ".kt"): String {
    val sb = StringBuilder()
    for (i in 1..16) {
        sb.append(('a'..'z').random())
    }
    return sb.toString() + extension
}

// 将内容保存到随机命名的文件中
fun saveContentToRandomFile(content: String): String {
    val randomFileName = generateRandomFileName()
    val file = File(randomFileName)
    file.writeText(content)
    println("Content saved to: $randomFileName")
    return randomFileName
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    // 使用协程发起网络请求
    val result = withContext(Dispatchers.IO) {
        fetchNetworkData()
    }
    
    println("收到响应: $result")
    
    // 将响应保存到随机命名的.kt文件中
    val randomFileName = saveContentToRandomFile(result)
    
    println("完成！响应已保存到 $randomFileName")
}
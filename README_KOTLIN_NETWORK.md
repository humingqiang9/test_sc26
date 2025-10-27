# Kotlin协程网络请求示例

这个项目演示了如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中。

## 功能说明

1. 使用Ktor客户端发起HTTP GET请求到`https://httpbin.org/get`
2. 使用Kotlin协程处理异步网络请求
3. 生成随机文件名（16位随机字母 + .kt扩展名）
4. 将网络请求的响应内容保存到随机命名的.kt文件中

## 代码结构

- `fetchNetworkData()`: 使用Ktor客户端发起网络请求
- `generateRandomFileName()`: 生成随机文件名
- `saveContentToRandomFile()`: 将内容保存到随机命名的文件
- `main()`: 使用`runBlocking`启动协程并执行整个流程

## 依赖

- `kotlinx-coroutines-core`: 提供协程功能
- `ktor-client-core` 和 `ktor-client-cio`: 提供HTTP客户端功能
- `ktor-client-content-negotiation` 和 `ktor-serialization-kotlinx-json`: 提供JSON序列化支持

## 运行方法

要运行此程序，您需要:

1. 确保已安装Java和Kotlin
2. 添加必要的依赖到项目中
3. 运行 `kotlin KotlinNetworkRequestWithRandomFile.kt`

## 预期输出

程序会输出类似以下内容：
```
发起网络请求...
收到响应: {"args": {}, "headers": {...}, "origin": "xxx.xxx.xxx.xxx", "url": "https://httpbin.org/get"}
Content saved to: abcdefghijklmnop.kt
完成！响应已保存到 abcdefghijklmnop.kt
```

生成的随机命名文件将包含网络请求的响应内容。
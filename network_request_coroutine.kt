import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

// 模拟网络请求的协程函数
suspend fun makeNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
    try {
        val connection = URL(url).openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.setRequestProperty("User-Agent", "KotlinCoroutineClient/1.0")
        
        val response = StringBuilder()
        BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
            var line: String?
            while (reader.readLine().also { line = it } != null) {
                response.append(line)
            }
        }
        
        connection.disconnect()
        response.toString()
    } catch (e: Exception) {
        "Error: ${e.message}"
    }
}

// 主函数演示协程网络请求
fun main() = runBlocking {
    println("发起网络请求...")
    
    // 使用协程发起网络请求
    val deferredResponse = async {
        makeNetworkRequest("https://httpbin.org/get")
    }
    
    // 等待结果
    val result = deferredResponse.await()
    println("响应长度: ${result.length} 字符")
    println("响应预览: ${result.take(200)}...")
    
    // 可以同时发起多个请求
    println("\n同时发起多个请求...")
    val requests = listOf(
        async { makeNetworkRequest("https://httpbin.org/delay/1") },
        async { makeNetworkRequest("https://httpbin.org/delay/2") },
        async { makeNetworkRequest("https://httpbin.org/json") }
    )
    
    requests.awaitAll().forEachIndexed { index, response ->
        println("请求 $index 响应长度: ${response.length} 字符")
    }
    
    println("\n所有网络请求完成!")
}
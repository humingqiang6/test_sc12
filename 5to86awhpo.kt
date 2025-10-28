import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.random.Random

// 使用Kotlin协程发起网络请求的函数
suspend fun fetchNetworkData(url: String): String = withContext(Dispatchers.IO) {
    try {
        val connection = URL(url).openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.setRequestProperty("User-Agent", "KotlinCoroutineClient/1.0")
        connection.setRequestProperty("Accept", "application/json")
        
        val responseCode = connection.responseCode
        println("发送GET请求到: $url")
        println("响应码: $responseCode")
        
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
        "网络请求失败: ${e.message}"
    }
}

// 主函数演示协程网络请求
fun main() = runBlocking {
    println("使用Kotlin协程发起网络请求示例")
    
    // 发起单个网络请求
    println("\n--- 单个网络请求 ---")
    val response = fetchNetworkData("https://httpbin.org/get")
    println("响应数据长度: ${response.length} 字符")
    
    // 并发发起多个网络请求
    println("\n--- 并发网络请求 ---")
    val requests = (1..3).map { index ->
        async {
            val delay = Random.nextInt(1000, 3000).toLong() // 随机延迟1-3秒
            delay(delay) // 模拟网络延迟
            fetchNetworkData("https://httpbin.org/delay/${Random.nextInt(1,3)}")
        }
    }
    
    val results = awaitAll(*requests.toTypedArray())
    results.forEachIndexed { index, result ->
        println("请求 ${index + 1} 响应长度: ${result.length} 字符")
    }
    
    println("\n所有网络请求完成!")
}
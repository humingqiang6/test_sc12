package main

import (
	"fmt"
	"sync"
)

func main() {
	var wg sync.WaitGroup
	
	// 设置要等待的协程数量
	wg.Add(10)
	
	// 启动10个协程，每个协程打印一个数字
	for i := 1; i <= 10; i++ {
		go func(num int) {
			defer wg.Done()
			fmt.Println(num)
		}(i)
	}
	
	// 等待所有协程完成
	wg.Wait()
}
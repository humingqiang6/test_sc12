package main

import (
	"fmt"
	"sync"
	"time"
)

func main() {
	var wg sync.WaitGroup
	
	// Launch 10 goroutines to print numbers 1 to 10
	for i := 1; i <= 10; i++ {
		wg.Add(1)
		go func(num int) {
			defer wg.Done()
			time.Sleep(time.Millisecond * 100) // Small delay to see concurrency in action
			fmt.Println(num)
		}(i)
	}
	
	// Wait for all goroutines to finish
	wg.Wait()
}
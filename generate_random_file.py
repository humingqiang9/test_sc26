import random
import string

# 生成随机文件名
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"{random_name}.go"

# Go程序代码
go_code = '''package main

import (
	"fmt"
	"sync"
	"time"
)

func main() {
	var wg sync.WaitGroup
	
	for i := 1; i <= 10; i++ {
		wg.Add(1)
		go func(num int) {
			defer wg.Done()
			time.Sleep(time.Millisecond * 10) // 稍微延迟以展示并发效果
			fmt.Println(num)
		}(i)
	}
	
	wg.Wait() // 等待所有协程完成
}
'''

# 写入文件
with open(filename, 'w') as f:
    f.write(go_code)

print(f"Go程序已保存到 {filename}")
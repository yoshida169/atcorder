package main

import (
	"bufio"
	"fmt"
	"os"
)

func countAtMostK(a []int, k int) int64 {
	if k < 0 {
		return 0
	}

	n := len(a)
	freq := make([]int, n+1) // Ai は 1..N
	distinct := 0
	var ans int64
	l := 0

	for r := 0; r < n; r++ {
		if freq[a[r]] == 0 {
			distinct++
		}
		freq[a[r]]++

		for distinct > k {
			freq[a[l]]--
			if freq[a[l]] == 0 {
				distinct--
			}
			l++
		}

		// 右端 r に対して、左端を l..r のどこにしても種類数は高々 k
		ans += int64(r - l + 1)
	}

	return ans
}

func main() {
	in := bufio.NewReaderSize(os.Stdin, 1<<20)

	var n, k int
	fmt.Fscan(in, &n, &k)

	a := make([]int, n)
	for i := 0; i < n; i++ {
		fmt.Fscan(in, &a[i])
	}

	// ちょうど K 種類 = 高々 K 種類 - 高々 K-1 種類
	ans := countAtMostK(a, k) - countAtMostK(a, k-1)
	fmt.Println(ans)
}

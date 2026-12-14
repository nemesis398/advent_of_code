# Advent of Code

My solutions to the [Advent of Code](https://adventofcode.com) puzzles, written by hand in [Odin](https://odin-lang.org).

## Why

Most of the code in my other projects is written by Claude, and I check it. These I write by hand, because I like solving problems and coding a bit.

## An example

2015, day 1, part 2: at which character does Santa enter the basement for the first time?

```odin
package main

import "core:fmt"
import "core:os"

main :: proc() {
	floor, turn: int

	buf: [10240]byte

	l, err := os.read(os.stdin, buf[:])
	if err != nil {
		fmt.eprintln("Error reading: ", err)
		return
	}

	for c in buf[:l - 1] {
		floor += c == '(' ? 1 : -1
		turn += 1
		if floor < 0 do break
	}

	fmt.println(turn)
}
```

## Progress

I started with 2015, so it's the only year with solutions so far.

| Year | Days with both stars |
| --- | --- |
| [2015](2015/OVERVIEW.md) | 4 of 25 |

## Run one

Every puzzle has its own folder, `YEAR/dayDD-PART`, and reads its input from standard input. You need [Odin](https://odin-lang.org/docs/install/) and your own input from the Advent of Code page:

```sh
odin run 2015/day01-02 < input.txt
```

## License

[MIT](LICENSE)

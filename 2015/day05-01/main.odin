package main

import "core:bufio"
import "core:fmt"
import "core:os"
import "core:text/regex"

NOT_CONTAIN :: "ab|cd|pq|xy"
DOUBLE_CHAR :: "aa|bb|cc|dd|ee|ff|gg|hh|ii|jj|kk|ll|mm|nn|oo|pp|qq|rr|ss|tt|uu|vv|ww|xx|yy|zz"
THREE_VOWELS :: "(?:[^aeiou]*[aeiou]){3}"

main :: proc() {
	total: int

	// RegEx
	not_contain := create_regex(NOT_CONTAIN)
	double_char := create_regex(DOUBLE_CHAR)
	three_vowels := create_regex(THREE_VOWELS)
	defer regex.destroy(not_contain)
	defer regex.destroy(double_char)
	defer regex.destroy(three_vowels)

	scanner: bufio.Scanner
	bufio.scanner_init(&scanner, os.to_reader(os.stdin))
	defer bufio.scanner_destroy(&scanner)

	for bufio.scanner_scan(&scanner) {
		str := bufio.scanner_text(&scanner)

		if found(double_char, str) && found(three_vowels, str) && !found(not_contain, str) do total += 1
	}
	if err := bufio.scanner_error(&scanner); err != nil {
		fmt.eprintln("read error:", err)
		os.exit(1)
	}

	fmt.println(total)
}

create_regex :: proc(pattern: string) -> regex.Regular_Expression {
	re, err := regex.create(pattern, {.No_Capture})
	if err != nil {
		fmt.eprintfln("failed creating regex %q: %v", pattern, err)
		os.exit(1)
	}
	return re
}

found :: proc(re: regex.Regular_Expression, s: string) -> bool {
	_, ok := regex.match(re, s)
	return ok
}

#!/usr/bin/env ruby

require_relative 'test.rb'
require_relative 'test_data.rb'

def select_uniq_characters(string)
  string.chars.uniq
end

assert_equal("select_uniq_characters('')", [])
assert_equal("select_uniq_characters('?')", ['?'])
assert_equal("select_uniq_characters('aa')", ['a'])
assert_equal("select_uniq_characters('aabcdd')", ['a', 'b', 'c', 'd'])

def minimal_period(string)
  len = string.length
  for period_len in 1..len
    i0 = 0
    i1 = period_len
    while i0 < len
      if (string[i0] == string[i1]) || (i1 >= len)
        i0 += 1
        i1 += 1
      else
        break
      end
    end

    return string[0..period_len - 1] if i0 == len
  end

  string
end

assert_equal("minimal_period('abcabc')", 'abc')
assert_equal("minimal_period('abcabca')", 'abc')
assert_equal("minimal_period('a')", 'a')
assert_equal("minimal_period('ab')", 'ab')
assert_equal("minimal_period('aba')", 'ab')
assert_equal("minimal_period('abab')", 'ab')
assert_equal("minimal_period('abcabca')", 'abc')
assert_equal("minimal_period('abcaabca')", 'abca')
assert_equal("minimal_period('rgbrgbrgbr')", 'rgb')
assert_equal("minimal_period('aaabaaac')", 'aaabaaac')

def count_instructions(data:)
  chars = select_uniq_characters(data) - ['?']
  return 1 if chars.size == 0
  return 1 if chars.size == 1

  period = minimal_period(data)
  period.size
end

assert_equal("count_instructions(data: '?')", 1)
assert_equal("count_instructions(data: $barcode_05_1.barcode)", 1)
assert_equal("count_instructions(data: $barcode_06_1.barcode)", 1)

assert_equal("count_instructions(data: $barcode_01_3.barcode)", 3)
assert_equal("count_instructions(data: $barcode_02_2.barcode)", 2)
assert_equal("count_instructions(data: $barcode_04_4.barcode)", 4)
assert_equal("count_instructions(data: $barcode_03_5.barcode)", 5)

if $PROGRAM_NAME == __FILE__
  data = File.read("04_input.txt", chomp: true)

  assert_equal("$barcodes.sum { count_instructions(data: _1.barcode) }", 16)
end

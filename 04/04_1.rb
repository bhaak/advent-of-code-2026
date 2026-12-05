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

def select_candidates(string, replacement)
  return [string] if !string.include?('?')

  candidates = []
  string.chars.each_with_index { |char, index|
    next if char != '?'

    replacement.map { |r|
      candidates << string.dup.tap { _1[index] = r }
    }
  }
  if candidates.any? { _1.include?('?')}
    candidates = candidates.map { |candidate|
      select_candidates(candidate, replacement)
    }.flatten.uniq.sort
  end

  candidates
end

assert_equal("select_candidates('', [])", [''])
assert_equal("select_candidates('a', [])", ['a'])
assert_equal("select_candidates('a?', ['b'])", ['ab'])
assert_equal("select_candidates('a?', ['a', 'b'])", ['aa', 'ab'])
assert_equal("select_candidates('a??', ['a', 'b'])", ['aaa', 'aab',
                                                      'aba', 'abb'])

def count_instructions(data:)
  replacement_chars = select_uniq_characters(data)
  return 1 if replacement_chars == ['?']

  potential_barcodes = select_candidates(data,
                                         replacement_chars - ['?'])

  period = potential_barcodes.map { minimal_period(_1) }.min_by(&:size)
  period.size
end

assert_equal("count_instructions(data: '?')", 1)
assert_equal("count_instructions(data: 'a')", 1)
assert_equal("count_instructions(data: 'ab')", 2)
assert_equal("count_instructions(data: 'abb')", 3)
assert_equal("count_instructions(data: $barcode_01_3.barcode)", 3)
assert_equal("count_instructions(data: $barcode_02_2.barcode)", 2)
assert_equal("count_instructions(data: $barcode_03_5.barcode)", 5)
assert_equal("count_instructions(data: $barcode_04_4.barcode)", 4)
assert_equal("count_instructions(data: $barcode_05_1.barcode)", 1)
assert_equal("count_instructions(data: $barcode_06_1.barcode)", 1)

if $PROGRAM_NAME == __FILE__
  data = File.read("04_input.txt", chomp: true)

  assert_equal("$barcodes.sum { count_instructions(data: _1.barcode) }", 16)
  instructions = data.split.map.with_index { |barcode, index|
    count_instructions(data: barcode).tap { |instruction|
      puts "#{Time.now}: #{index} #{barcode} #{instruction}"
    }
  }
  puts "result: #{instructions.sum}"
end

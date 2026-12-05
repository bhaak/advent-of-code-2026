#!/usr/bin/env ruby

require_relative 'test.rb'
require_relative 'test_data.rb'

def count_instructions(data:)
  len = data.length

  for p in 1..len
    slots = []
    for i in 0..len
      next if i + p >= len
      d1 = data[i]
      d2 = data[i + p]

      if d1 == '?' && d2 == '?'
        next
      elsif d1 == '?' && d2 != '?'
        d1 = d2
      elsif d1 != '?' && d2 == '?'
        d2 = d1
      end

      break if d1 != d2

      if slots[i % p] && slots[i % p] != d1
        break
      end

      slots[i % p] = d1
    end

    return p if i == len
  end

  raise 'should not happen'
end

assert_equal("count_instructions(data: 'abcdabc')", 4)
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
assert_equal("count_instructions(data:
             'rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r')",
             16) # 'rrovbrgogryybvro'

if $PROGRAM_NAME == __FILE__
  data = File.read("04_input.txt", chomp: true)

  instructions = data.split.join
  puts "result: #{count_instructions(data: instructions)}"
end

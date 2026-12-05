#!/usr/bin/env ruby

require_relative 'test.rb'
require_relative 'test_data.rb'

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

assert_equal("count_instructions(data:
             'rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r')",
             'rrovbrgogryybvro')

if $PROGRAM_NAME == __FILE__
  data = File.read("04_input.txt", chomp: true)

  instructions = data.split.join
  require('pry'); binding.pry if $stdout.tty? # rubocop:disable
  puts "result: #{count_instructions(data: instruction)}"
end

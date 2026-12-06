#!/usr/bin/env ruby

require_relative '05_1.rb'

TEST_OPS = [
  :push_9,
  :times_9,
  :divide_by_2,
  :replace_1_with_9,
  :octal,
  :bksp,
]

$seen = {}
microwave = Microwave.new
value = 0
candidates = Set.new

def check_ops(value, seen, ops, depth)
  candidates = Set.new
  ops.each { |op|
    mw = Microwave.new(value).send(op)
    new_value = mw.to_i
    puts "Depth: #{depth}, value: #{value}, #{op}, #{seen.keys.size}"
    if new_value < 10_000 && !seen[new_value]
      seen[new_value] = true
      candidates << new_value
    end
  }

  candidates.each { |new_value|
    check_ops(new_value, seen, ops, depth + 1)
  }
end

check_ops(0, $seen, TEST_OPS, 0)
assert_equal("$seen.keys.sum", 35332647)

$seen = {}
check_ops(0, $seen, OPS, 0)
puts "Result: #{$seen.keys.sum}"

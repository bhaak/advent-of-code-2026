#!/usr/bin/env ruby

require_relative 'test.rb'

WEIGHTS = 'roygbvroygbv'

# implicit starting point at r
$steps = {}
WEIGHTS[0..5].chars.each do |w1|
  WEIGHTS[1..-1].chars.each do |w2|
    $steps[w1] ||= {}
    offset = WEIGHTS.index(w1)
    $steps[w1][w2] = WEIGHTS[(offset + 1)..(offset + 6)].index(w2) + 1
  end
end

def distance(program)
  position = 'r'
  sum = 0
  program.strip.chars.each do |b|
    index = $steps[position][b]
    sum += index
    position = b
  end

  sum
end

assert_equal("distance('o')", 1)
assert_equal("distance('y')", 2)
assert_equal("distance('g')", 3)
assert_equal("distance('b')", 4)
assert_equal("distance('v')", 5)
assert_equal("distance('r')", 6)
assert_equal("distance('rr')", 12)

if $PROGRAM_NAME == __FILE__
  route = File.read("02_input", chomp: true)

  assert_equal("distance('roygbv')", 11)
  assert_equal("distance('vbgyor')", 30)
  assert_equal("distance('vvvvvv')", 35)

  assert_equal("distance('o')", 1)
  assert_equal("distance('ob')", 4)
  assert_equal("distance('obb')", 10)
  assert_equal("distance('obbv')", 11)
  assert_equal("distance('obbv')", 11)
  assert_equal("distance('obbvb')", 16)

  puts "result: #{distance(route)}"
end

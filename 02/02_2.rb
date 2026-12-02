#!/usr/bin/env ruby

require_relative '02_1'

def optimized_program(program)
  tally = program.chars.tally(Hash.new(0))
  [
    'r' * tally['r'],
    'v' * tally['v'], # order by reverse WEIGHTS
    'b' * tally['b'],
    'g' * tally['g'],
    'y' * tally['y'],
    'o' * tally['o']
  ].join
end

def optimized_distance(program)
  distance(optimized_program(program))
end

if $PROGRAM_NAME == __FILE__
  route = File.read("02_input", chomp: true)

  assert_equal("optimized_program('ryr')", 'rry')
  assert_equal("optimized_program('rybrb')", 'rrbby')

  # the program rybryb could be rearranged into rrbbyy, giving a total distance of 32.
  assert_equal("optimized_program('rybryb')", 'rrbbyy')
  assert_equal("distance('rybryb')", 16)
  assert_equal("optimized_distance('rybryb')", 32)

  # The program vrvbvg could be rearranged into rvvvbg, a total distance of 33.
  assert_equal("optimized_program('vrvbvg')", 'rvvvbg')
  assert_equal("distance('vrvbvg')", 21)
  assert_equal("optimized_distance('rvvvbg')", 33)

  # The program groovyyoyo could be rearranged for a total distance of 55.
  assert_equal("optimized_distance('groovyyoyo')", 55)

  # The program roygbvroygbvroygbv could be rearranged for a total distance of 103.
  assert_equal("optimized_distance('roygbvroygbvroygbv')", 103)

  puts "result: #{optimized_distance(route)}"
end

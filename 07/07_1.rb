#!/usr/bin/env ruby

require_relative 'test.rb'

testdata = <<~DATA
A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B
DATA

class Coordinate
  attr_reader :x, :y

  def initialize(x, y)
    @x, @y = x, y
  end

  def to_s
    "(#{@x}, #{@y})"
  end
end

assert_equal("Coordinate.new(1, 2).to_s", '(1, 2)')

def parse_instruction(instruction)
  case instruction
  when /^([A-Z]+) is at ([\d]+),([\d]+)$/
    "def #{$1} = Coordinate.new(#{$2}, #{$3})"
  when /^([A-Z]+) is ([+-])([\d]+),([+-])([\d]+) from ([A-Z]+)$/
    "def #{$1} = Coordinate.new(self.#{$6}.x #{$2} #{$3}, self.#{$6}.y #{$4} #{$5})"
  when /^([A-Z]+) is between ([A-Z]+) and ([A-Z]+)$/
    "def #{$1} = Coordinate.new((self.#{$2}.x + self.#{$3}.x) / 2, (self.#{$2}.y + self.#{$3}.y) / 2)"
  else
    raise "unknown instruction: #{instruction}"
  end
end

assert_equal("parse_instruction('FF is at 9960,13817')",
             'def FF = Coordinate.new(9960, 13817)')
assert_equal("parse_instruction('BB is +17,-161 from AA')",
             'def BB = Coordinate.new(self.AA.x + 17, self.AA.y - 161)')
assert_equal("parse_instruction('AA is between BB and CC')",
             'def AA = Coordinate.new((self.BB.x + self.CC.x) / 2, (self.BB.y + self.CC.y) / 2)')

def parse(string)
  string.lines.map { |line|
    parse_instruction(line)
  }
end

test_program = parse(testdata)
test_program.each { |c|
  puts c
  eval c
}
assert_equal("self.SHOVEL.to_s", "(10185, 13797)")

if $PROGRAM_NAME == __FILE__
  data = File.read("07_input.txt", chomp: true)
  program = parse(data)
  program.each { eval _1 }
  puts "Instruction count: #{program.size}"
  puts "Result: #{self.SHOVEL.to_s}"
end

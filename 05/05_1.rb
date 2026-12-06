#!/usr/bin/env ruby

require_relative 'test.rb'

OPS = [
  :push_1,
  :times_6,
  :push_8,
  :replace_0_with_5,
  :divide_by_3,
  :octal,
  :bksp,
  :replace_1_with_9,
  :times_9,
]

class Microwave
  def initialize(value = 0)
    @value = value.to_s
    @base = 10
  end

  def to_i
    @value.to_i
  end

  def bksp
    @value = @value[0..-2] || ''
  end

  def octal
    old_base = @base
    @base = 8
    @value = @value.to_i(old_base).to_s(@base)
  end

  def push_1
    @value = @value + '1'
  end

  def push_8
    @value = (@value.to_i(@base) * @base + 8).to_s(@base)
  end

  def divide_by_3
    @value = (@value.to_i(@base) / 3).to_s(@base)
  end

  def times_6
    @value = (@value.to_i(@base) * 6).to_s(@base)
  end

  def times_9
    @value = (@value.to_i(@base) * 9).to_s(@base)
  end

  def replace_0_with_5
    @value = @value.gsub('0', '5')
  end

  def replace_1_with_9
    @value = @value.gsub('1', '9')
  end
end

assert_equal("Microwave.new(1).to_i", 1)
assert_equal("Microwave.new(2).push_1", '21')
assert_equal("Microwave.new(7).push_1", '71')
assert_equal("Microwave.new(3).push_8", '38')
assert_equal("m = Microwave.new(3); m.octal; m.push_8", '40')
assert_equal("Microwave.new(123).bksp", '12')
assert_equal("Microwave.new(121).divide_by_3", '40')
assert_equal("Microwave.new(3).times_6", '18')
assert_equal("m = Microwave.new(3); m.octal; m.times_6", '22')
assert_equal("Microwave.new(3).times_9", '27')
assert_equal("m = Microwave.new(3); m.octal; m.times_9", '33')
assert_equal("Microwave.new(1020304).replace_0_with_5", '1525354')
assert_equal("Microwave.new(123123).replace_1_with_9", '923923')
assert_equal("Microwave.new(8).octal", '10')
assert_equal("m = Microwave.new(8); m.octal; m.octal", '10')

if $PROGRAM_NAME == __FILE__
end

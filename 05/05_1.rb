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
    @value.to_i(@base)
  end

  def to_s
    @value
  end

  def bksp
    @value = @value[0..-2] || ''
    self
  end

  def octal
    old_base = @base
    @base = 8
    @value = @value.to_i(old_base).to_s(@base)
    self
  end

  def push_1
    @value = @value + '1'
    self
  end

  def push_8
    @value = (@value.to_i(@base) * @base + 8).to_s(@base)
    self
  end

  def divide_by_3
    @value = (@value.to_i(@base) / 3).to_s(@base)
    self
  end

  def times_6
    @value = (@value.to_i(@base) * 6).to_s(@base)
    self
  end

  def times_9
    @value = (@value.to_i(@base) * 9).to_s(@base)
    self
  end

  def replace_0_with_5
    @value = @value.gsub('0', '5')
    self
  end

  def replace_1_with_9
    @value = @value.gsub('1', '9')
    self
  end
end

assert_equal("Microwave.new(1).to_i", 1)
assert_equal("Microwave.new(1).to_s", '1')
assert_equal("Microwave.new(8).octal.to_i", 8)
assert_equal("Microwave.new(8).octal.to_s", '10')
assert_equal("Microwave.new(2).push_1.to_s", '21')
assert_equal("Microwave.new(7).push_1.to_s", '71')
assert_equal("Microwave.new(3).push_8.to_s", '38')
assert_equal("Microwave.new(3).octal.push_8.to_s", '40')
assert_equal("Microwave.new(123).bksp.to_s", '12')
assert_equal("Microwave.new(121).divide_by_3.to_s", '40')
assert_equal("Microwave.new(3).times_6.to_s", '18')
assert_equal("Microwave.new(3).octal.times_6.to_s", '22')
assert_equal("Microwave.new(3).times_9.to_s", '27')
assert_equal("Microwave.new(3).octal.times_9.to_s", '33')
assert_equal("Microwave.new(1020304).replace_0_with_5.to_s", '1525354')
assert_equal("Microwave.new(123123).replace_1_with_9.to_s", '923923')
assert_equal("Microwave.new(8).octal.to_s", '10')
assert_equal("Microwave.new(8).octal.octal.to_s", '10')
assert_equal("Microwave.new(8).push_1.push_8.times_6.to_s", '4908')

if $PROGRAM_NAME == __FILE__
end

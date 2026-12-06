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
  :times_7,
]

class Microwave
  def initialize(value = 0)
    @value = value.to_s
  end

  def to_i
    @value.to_i
  end

  def to_s
    @value
  end

  def bksp
    @value = @value[0..-2] || ''
    self
  end

  def octal
    @value = @value.to_i.to_s(8)
    self
  end

  def push_x(x)
    @value = (@value.to_i * 10 + x).to_s
    self
  end
  def push_1 = push_x(1)
  def push_8 = push_x(8)
  def push_9 = push_x(9)

  def divide_by_x(x)
    @value = (@value.to_i / x).to_s
    self
  end
  def divide_by_2 = divide_by_x(2)
  def divide_by_3 = divide_by_x(3)

  def times_x(x)
    @value = (@value.to_i * x).to_s
    self
  end
  def times_6 = times_x(6)
  def times_7 = times_x(7)
  def times_9 = times_x(9)

  def replace_0_with_5
    @value = @value.gsub('0', '5')
    self
  end

  def replace_1_with_9
    @value = @value.gsub('1', '9')
    self
  end
end

if $PROGRAM_NAME == __FILE__
  assert_equal("Microwave.new(1).to_i", 1)
  assert_equal("Microwave.new(1).to_s", '1')
  assert_equal("Microwave.new(8).octal.to_i", 10)
  assert_equal("Microwave.new(8).octal.to_s", '10')
  assert_equal("Microwave.new(2).push_1.to_s", '21')
  assert_equal("Microwave.new(7).push_1.to_s", '71')
  assert_equal("Microwave.new(3).push_8.to_s", '38')
  assert_equal("Microwave.new(3).octal.push_8.to_s", '38')
  assert_equal("Microwave.new(123).bksp.to_s", '12')
  assert_equal("Microwave.new(121).divide_by_3.to_s", '40')
  assert_equal("Microwave.new(3).times_6.to_s", '18')
  assert_equal("Microwave.new(3).octal.times_6.to_s", '18')
  assert_equal("Microwave.new(3).times_9.to_s", '27')
  assert_equal("Microwave.new(3).octal.times_9.to_s", '27')
  assert_equal("Microwave.new(1020304).replace_0_with_5.to_s", '1525354')
  assert_equal("Microwave.new(123123).replace_1_with_9.to_s", '923923')
  assert_equal("Microwave.new(8).octal.to_s", '10')
  assert_equal("Microwave.new(8).octal.octal.to_s", '12')
  assert_equal("Microwave.new(8).push_1.push_8.times_6.to_s", '4908')

  assert_equal("Microwave.new.replace_0_with_5.to_s", '5')
  assert_equal("Microwave.new.push_1.replace_0_with_5.to_s", '1')
  assert_equal("Microwave.new.push_8.replace_0_with_5.to_s", '8')
  assert_equal("Microwave.new.replace_0_with_5.push_1.to_s", '51')
  assert_equal("Microwave.new.replace_0_with_5.push_8.to_s", '58')

  assert_equal("Microwave.new.push_9.octal.bksp.to_i", 1)
  assert_equal("Microwave.new.push_9.divide_by_2.divide_by_2.to_s", '2')
  assert_equal("Microwave.new.push_9.divide_by_2.to_i", 4)
  assert_equal("Microwave.new.push_9.octal.divide_by_2.to_i", 5)
  assert_equal("Microwave.new.push_9.times_9.bksp.to_i", 8)
  assert_equal("Microwave.new.push_9.to_s", '9')
  assert_equal("Microwave.new.push_9.octal.to_s", '11')
  assert_equal("Microwave.new.push_9.octal.octal.to_s", '13')
  assert_equal("Microwave.new.push_9.divide_by_2.times_9.to_i", 36)
  assert_equal("Microwave.new.push_9.times_9.divide_by_2.to_i", 40)
  assert_equal("Microwave.new.push_9.push_9.divide_by_2.to_i", 49)
  assert_equal("Microwave.new.push_9.times_9.to_i", 81)
  assert_equal("Microwave.new.push_9.times_9.replace_1_with_9.to_i", 89)
  assert_equal("Microwave.new.push_9.push_9.to_i", 99)
  assert_equal("Microwave.new.push_9.octal.push_9.to_s", '119')
  assert_equal("Microwave.new.push_9.times_9.octal.to_s", '121')
  assert_equal("Microwave.new.push_9.push_9.octal.to_s", '143')
  assert_equal("Microwave.new.push_9.times_9.times_9.to_i", 729)
  assert_equal("Microwave.new.push_9.times_9.push_9.to_i", 819)
  assert_equal("Microwave.new.push_9.push_9.times_9.to_i", 891)
  assert_equal("Microwave.new.push_9.push_9.push_9.to_i", 999)
  assert_equal("Microwave.new(123).octal.to_s", '173')
  assert_equal("Microwave.new(123).octal.octal.to_s", '255')

  numbers = [0]
  for i in OPS
    numbers << Microwave.new.send(i).to_i
    for j in OPS
      numbers << Microwave.new.send(i).send(j).to_i
      for k in OPS
        numbers << Microwave.new.send(i).send(j).send(k).to_i
      end
    end
  end
  puts "Result: #{numbers.uniq.sum}"
end

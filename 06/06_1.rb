#!/usr/bin/env ruby

require_relative 'test.rb'

# Notes:
# the light in the exact middle has 4 connections
# it is at the coordinates width/2 and height/2
# edge lights have only 2 connections

# undirected edge
class Edge
  attr_reader :from, :to

  def initialize(from:, to:)
    @from = from < to ? from : to
    @to = from < to ? to : from
  end

  def to_s
    "(#{@from}, #{@to})"
  end
end

assert_equal("Edge.new(from: 1, to: 2).to_s", '(1, 2)')
assert_equal("Edge.new(from: 2, to: 1).to_s", '(1, 2)')

exit 1

testdata = <<~DATA
7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3
DATA

if $PROGRAM_NAME == __FILE__
  route = File.read("06_input.txt", chomp: true)

  puts "Result: #{}"
end

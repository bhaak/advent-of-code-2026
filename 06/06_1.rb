#!/usr/bin/env ruby

require_relative 'test.rb'

# Notes:
# the light in the exact middle has 4 connections
# it is at the coordinates width/2 and height/2
# edge lights have only 2 connections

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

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

class Node
  attr_accessor :id, :up, :down, :left, :right

  def initialize(id:)
    @id = id
  end

  def connected_to(edge:, direction:)
    return false if self.send(direction)

    to_id = edge.from == @id ? edge.to : edge.from
    self.send("#{direction}=", to_id)

    true
  end

  def to_s
    "(id: #{@id}, up: #{@up}, down: #{@down}, left: #{left}, right: #{@down})"
  end
end

$test_node_1 = Node.new(id: 1)
$test_node_2 = Node.new(id: 2)
$test_edge = Edge.new(from: 1, to: 2)
assert_equal("$test_node_1.to_s", '(id: 1, up: , down: , left: , right: )')
assert_equal("$test_node_1.connected_to(edge: $test_edge, direction: :up)", true)
assert_equal("$test_node_1.to_s", '(id: 1, up: 2, down: , left: , right: )')
assert_equal("$test_node_1.connected_to(edge: $test_edge, direction: :up)", false)

class Grid
  def initialize(edges:)
    @edges = edges
    @nodes = {}
    @create_nodes
  end

  def create_nodes
    @edges.each { |edge|
      @nodes[edge.from] ||= Node.new(id: edge.from)
      @nodes[edge.to] ||= Node.new(id: edge.to)
    }

    @nodes
  end
end

edges = [Edge.new(from: 1, to: 2), Edge.new(from: 1, to: 2)]
$test_grid = Grid.new(edges:)
assert_equal("$test_grid.create_nodes.keys", [1, 2])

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

def parse(string)
  connections = []
  string.lines.each { |line|
    from_id, connected_to = line.strip.split('-')
    from_id = from_id.to_i

    to_ids = connected_to.split(',').map(&:to_i)
    to_ids.each { |to_id|
      connections << Edge.new(from: from_id, to: to_id)
    }
  }
  connections
end

assert_equal("parse('1-2').map(&:to_s)", ["(1, 2)"])
assert_equal("parse('1-2,3').map(&:to_s)", ["(1, 2)", "(1, 3)"])

exit 1

if $PROGRAM_NAME == __FILE__
  route = File.read("06_input.txt", chomp: true)

  puts "Result: #{}"
end

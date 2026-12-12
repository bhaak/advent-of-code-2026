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
  attr_accessor :id, :up, :down, :left, :right, :nodes

  def initialize(id:)
    @id = id
    @nodes = []
  end

  def connected_to(edge:, direction:)
    return false if self.send(direction)

    to_id = edge.from == @id ? edge.to : edge.from
    self.send("#{direction}=", to_id)

    true
  end

  def add_node(id:)
    @nodes << id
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
    create_nodes
  end

  def create_nodes
    @edges.each { |edge|
      @nodes[edge.from] ||= Node.new(id: edge.from)
      @nodes[edge.from].add_node(id: edge.to)

      @nodes[edge.to] ||= Node.new(id: edge.to)
      @nodes[edge.to].add_node(id: edge.from)
    }

    @nodes
  end

  def corner_nodes
    return @corner_nodes if @corner_nodes

    @edges.flat_map { [_1.from, _1.to] }
      .tally
      .select { |_, count| count == 2 }
      .keys
      .sort
  end

  def calculate_distances(from:, distance: 0, distances: { from => 0})
    @nodes[from].nodes.each { |node|
      old_distance = distances[node] || 1_000
      new_distance = distance + 1
      if old_distance > new_distance
        distances[node] = new_distance
        calculate_distances(from: node,
                            distance: distances[node],
                            distances:)
      end
    }
    distances
  end

  def center
    # calculate the center as the node that has the same distance from
    # all 4 corner nodes
    corner_nodes
      .map { calculate_distances(from: _1) }
      .map(&:to_a)
      .reduce(&:&)
      .flatten
      .first
  end
end

edges = [Edge.new(from: 1, to: 2), Edge.new(from: 1, to: 2)]
$test_grid = Grid.new(edges:)
assert_equal("$test_grid.create_nodes.keys", [1, 2])

# 4 9 2
# 1 6 5
# 3 8 7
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

# 1 2 3
# 4 5 6
# 7 8 9
$test_3x3 = "1-2,4\n2-3,5\n3-6\n4-5,7\n5-6,8\n6-9\n7-8\n8-9"
$test_grid_3x3 = Grid.new(edges: parse($test_3x3))
assert_equal("$test_grid_3x3.corner_nodes", [1, 3, 7, 9])

assert_equal("$test_grid_3x3.calculate_distances(from: 1)[1]", 0)
assert_equal("$test_grid_3x3.calculate_distances(from: 1)[5]", 2)
assert_equal("$test_grid_3x3.calculate_distances(from: 1)[9]", 4)

$test_grid = Grid.new(edges: parse(testdata))
assert_equal("$test_grid.calculate_distances(from: 1)[6]", 1)
assert_equal("$test_grid.calculate_distances(from: 1)[9]", 2)
assert_equal("$test_grid.calculate_distances(from: 1)[7]", 3)

assert_equal("$test_grid_3x3.center", 5)
assert_equal("$test_grid.center", 6)

if $PROGRAM_NAME == __FILE__
  data = File.read("06_input.txt", chomp: true)
  grid = Grid.new(edges: parse(data))
  puts "Result: #{grid.center}"
end

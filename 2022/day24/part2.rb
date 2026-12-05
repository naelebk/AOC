#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def free?(grid, y, x, t, height, width)
  return false if grid[y][x] == '#'
  inner_h = height - 2
  inner_w = width - 2
  return true if y == 0 || y == height - 1
  grid[y][(x - 1 - t) % inner_w + 1] != '>' &&
  grid[y][(x - 1 + t) % inner_w + 1] != '<' &&
  grid[(y - 1 - t) % inner_h + 1][x] != 'v' &&
  grid[(y - 1 + t) % inner_h + 1][x] != '^'
end

def travel(grid, start, goal, height, width, t0 = 0)
  frontier = Set.new([start])
  t = t0
  until frontier.include?(goal)
    t += 1
    nxt = Set.new
    frontier.each do |y, x|
      [[0, 0], [1, 0], [-1, 0], [0, 1], [0, -1]].each do |dy, dx|
        ny = y + dy
        nx = x + dx
        next unless ny.between?(0, height - 1) && nx.between?(0, width - 1)
        nxt << [ny, nx] if free?(grid, ny, nx, t, height, width)
      end
    end
    frontier = nxt
  end
  t
end

Utils.time {
  YEAR = 2022
  DAY = 24
  LEVEL = 2

  grid = Utils.read_matrix('day24-input.txt')
  height, width = Utils.get_size_of_grid(grid)
  start, goal = Utils.find_all_in_grid('.', grid).minmax
  first = travel(grid, start, goal, height, width)
  second = travel(grid, goal, start, height, width, first)
  sum = travel(grid, start, goal, height, width, second)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 1.642200274 secondes
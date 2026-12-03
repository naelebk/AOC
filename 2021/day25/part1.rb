#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def step(grid)
  height, width = Utils.get_size_of_grid(grid)
  sens = true
  steps = 0
  2.times do
    before = grid
    result = Utils.deep_clone(before)
    height.times do |y|
      width.times do |x|
        current = before[y][x]
        next if current == '.'
        next if sens ? current == 'v' : current == '>'
        nx = (x + 1) % width
        ny = (y + 1) % height
        if sens
          if before[y][nx] == '.'
            result[y][x] = '.'
            result[y][nx] = '>'
            steps += 1
          end
        else
          if before[ny][x] == '.'
            result[y][x] = '.'
            result[ny][x] = 'v'
            steps += 1
          end
        end
      end
    end
    grid = result
    sens = false
  end
  [steps, grid]
end

Utils.time {
  YEAR = 2021
  DAY = 25
  LEVEL = 1

  grid = Utils.read_matrix('day25-input.txt')
  sum = 0
  loop do
    steps, grid = step(grid)
    sum += 1
    break if steps == 0
  end
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 9.115006481 secondes
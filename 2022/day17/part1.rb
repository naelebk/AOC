#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

SHAPES = [
  [[0, 0], [1, 0], [2, 0], [3, 0]],
  [[1, 0], [0, 1], [1, 1], [2, 1], [1, 2]],
  [[0, 0], [1, 0], [2, 0], [2, 1], [2, 2]],
  [[0, 0], [0, 1], [0, 2], [0, 3]],
  [[0, 0], [1, 0], [0, 1], [1, 1]]
]

# vrai si la pierre placée avec son coin bas gauche en (x, y) touche un mur, le sol, ou une pierre posée
# faux sinon
def blocked?(shape, x, y, chamber)
  shape.any? do |dx, dy|
    nx = x + dx
    ny = y + dy
    nx < 0 || nx >= WIDTH || ny < 0 || chamber.include?([nx, ny])
  end
end

Utils.time {
  YEAR = 2022
  DAY = 17
  LEVEL = 1
  WIDTH = 7
  ROCKS = YEAR

  input = Utils.read_lines('day17-input.txt').first.chars
  chamber = Set.new
  height = 0
  wind_index = 0

  ROCKS.times do |rocks|
    shape = SHAPES[rocks % SHAPES.size]
    x = 2
    y = height + 3
    loop do
      dx = input[wind_index] == '>' ? 1 : -1
      wind_index = (wind_index + 1) % input.size
      x += dx unless blocked?(shape, x + dx, y, chamber)
      break if blocked?(shape, x, y - 1, chamber)
      y -= 1
    end
    shape.each do |sx, sy|
      chamber << [x + sx, y + sy]
      height = [height, y + sy + 1].max
    end
  end
  puts height

  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, height, cookie)
}
# Execution: 0.453592124 secondes
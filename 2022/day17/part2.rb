#!/usr/bin/env ruby
# part2.rb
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
  LEVEL = 2
  WIDTH = 7
  ROCKS = 1000000000000

  input = Utils.read_lines('day17-input.txt').first.chars
  chamber = Set.new
  height = 0
  wind_index = 0
  tops = Array.new(WIDTH, 0)
  seen = {}
  heights = []
  extra = 0
  rocks = 0

  while rocks < ROCKS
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
      tops[x + sx] = [tops[x + sx], y + sy + 1].max
      height = [height, y + sy + 1].max
    end
    rocks += 1
    heights << height
    next if extra > 0

    key = [rocks % SHAPES.size, wind_index, tops.map { |t| height - t }]
    if seen.key?(key)
      start = seen[key]
      period = rocks - start
      gain = height - heights[start - 1]
      cycles = (ROCKS - rocks) / period
      extra = cycles * gain
      rocks += cycles * period
    else
      seen[key] = rocks
    end
  end
  sum = height + extra
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, height + extra, cookie)
}
# Execution: 0.070266718 secondes
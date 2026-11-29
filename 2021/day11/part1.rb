#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def step(g)
  size = g.size
  g.each { |row| row.map! { |v| v + 1 } }
  flashed = {}
  queue = []
  g.each_with_index {|row, i| row.each_with_index { |v, j| queue << [i, j] if v > 9 }}
  until queue.empty?
    i, j = queue.pop
    next if flashed[[i, j]]
    flashed[[i, j]] = true
    (-1..1).each do |di|
      (-1..1).each do |dj|
        ni, nj = i + di, j + dj
        next if (di == 0 && dj == 0) || ni < 0 || nj < 0 || ni >= size || nj >= size
        g[ni][nj] += 1
        queue << [ni, nj] if g[ni][nj] > 9
      end
    end
  end
  flashed.each_key { |i, j| g[i][j] = 0 }
  flashed.size
end

def flashes_after(grid, n)
  g = grid.map(&:dup)
  cells = g.size * g.size
  total = 0
  n.times do |t|
    total += step(g)
    if g.flatten.all?(&:zero?)
      remaining = n - (t + 1)
      return total + cells * (remaining / 10)
    end
  end
  total
end

Utils.time {
  YEAR = 2021
  DAY = 11
  LEVEL = 1
  STEPS = 100

  input = Utils.read_matrix('day11-input.txt').map { |array| array.map(&:to_i) }
  sum = flashes_after(input, STEPS)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.009769456 secondes
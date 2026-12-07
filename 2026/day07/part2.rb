#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'
require "z3"

Utils.time {
  YEAR = 2026
  DAY = 7
  LEVEL = 2

  solver = Z3::Solver.new
  pts = Hash.new {|h, name|
    h[name] = [Z3.Real("#{name}_x"), Z3.Real("#{name}_y")]
  }
  Utils.read_lines("day07-input.txt").reject(&:empty?).each do |line|
    p = line.split
    ax, ay = pts[p[0]]
    if p[2] == "at"
      x, y = p[3].split(",").map(&:to_i)
      solver.assert(ax == x)
      solver.assert(ay == y)
    elsif p[3] == "from"
      dx, dy = p[2].split(",").map(&:to_i)
      bx, by = pts[p[4]]
      solver.assert(ax == bx + dx)
      solver.assert(ay == by + dy)
    else
      bx, by = pts[p[3]]
      cx, cy = pts[p[5]]
      solver.assert(ax * 2 == bx + cx)
      solver.assert(ay * 2 == by + cy)
    end
  end
  solver.check
  model = solver.model
  x,y=pts["X"]
  res = "#{model[x]},#{model[y]}"
  puts res
  # cookie = Utils.get_cookie
  # Utils.submit_answer(YEAR, DAY, LEVEL, res, cookie)
}
# Execution: 0.060494759 secondes
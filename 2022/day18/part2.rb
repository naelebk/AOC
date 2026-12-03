#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2022
  DAY = 18
  LEVEL = 2

  input = Utils.read_csv('day18-input.txt').map{|array|array.map(&:to_i)}
  cubes = input.to_set
  dirs = [[1, 0, 0], [-1, 0, 0], [0, 1, 0], [0, -1, 0], [0, 0, 1], [0, 0, -1]]
  mins = input.transpose.map { |c| c.min - 1 }
  maxs = input.transpose.map { |c| c.max + 1 }
  queue = [mins]
  visited = Set.new([mins])
  sum = 0
  until queue.empty?
    current = queue.shift
    dirs.each do |d|
      nxt = current.zip(d).map(&:sum)
      next unless nxt.each_with_index.all? { |v, i| v.between?(mins[i], maxs[i]) }
      if cubes.include?(nxt)
        sum += 1
      elsif visited.add?(nxt)
        queue << nxt
      end
    end
  end
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.079880242 secondes
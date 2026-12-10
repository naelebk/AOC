#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def determine_fewest_instructions(grid)
  all_starts = Utils.find_all_in_grid("@",grid)
  all_finishes = Utils.find_all_in_grid("S",grid)
  costs = all_starts.map do |start|
    all_finishes.map do |finish|
      distance,_ = Utils.bfs_grid_path(grid,start,finish)
      distance
    end
  end
  memo = {}
  solve = lambda do |robot, used|
    return 0 if robot == all_starts.size
    return memo[[robot,used]] if memo.key?([robot,used])
    best = nil
    all_finishes.each_index do |j|
      next if used[j] == 1 || costs[robot][j].nil?
      rest = solve.(robot+1, used|(1<<j))
      next if rest.nil?
      total = costs[robot][j] + rest
      best = total if best.nil? || total < best
    end
    memo[[robot,used]] = best
  end
  solve.(0, 0)
end


Utils.time {
  YEAR = 2026
  DAY = 10
  LEVEL = 1

  input = Utils.read_blocks('day10-input.txt').map {|block| Array(block).map(&:chars)}
  sum = input.map {|grid|determine_fewest_instructions(grid)}.reduce(:*)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.021308547 secondes
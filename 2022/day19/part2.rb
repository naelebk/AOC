#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

MAX_MINUTES = 32

def search(costs, max_robots, minutes, robots, stock, score, best)
  best[0] = score if score > best[0]
  return if score + minutes * (minutes - 1) / 2 <= best[0]
  3.downto(0) do |type|
    next if type < 3 && robots[type] >= max_robots[type]
    wait = 0
    possible = true
    3.times do |k|
      need = costs[type][k] - stock[k]
      next if need <= 0
      if robots[k] == 0
        possible = false
        break
      end
      wait = [wait, (need + robots[k] - 1) / robots[k]].max
    end
    next unless possible
    remaining = minutes - wait - 1
    next if remaining <= 0
    new_stock = (0...3).map { |k| stock[k] + robots[k] * (wait + 1) - costs[type][k] }
    new_robots = robots.dup
    new_score = score
    if type == 3
      new_score += remaining
    else
      new_robots[type] += 1
    end
    search(costs, max_robots, remaining, new_robots, new_stock, new_score, best)
  end
end

def largest_geodes(line)
  id, ore, clay, obsidian_ore, obsidian_clay, geode_ore, geode_obsidian = line
  costs = [
    [ore, 0, 0],
    [clay, 0, 0],
    [obsidian_ore, obsidian_clay, 0],
    [geode_ore, 0, geode_obsidian]
  ]
  max_robots = [[ore, clay, obsidian_ore, geode_ore].max, obsidian_clay, geode_obsidian]
  best = [0]
  search(costs, max_robots, MAX_MINUTES, [1, 0, 0], [0, 0, 0], 0, best)
  best[0]
end

Utils.time {
  YEAR = 2022
  DAY = 19
  LEVEL = 2

  sum = Utils.read_lines("day19-input.txt").first(3).map {|line|
    if (m = line.match(/Blueprint (\d+): Each ore robot costs (\d+) ore. Each clay robot costs (\d+) ore. Each obsidian robot costs (\d+) ore and (\d+) clay. Each geode robot costs (\d+) ore and (\d+) obsidian./))
      largest_geodes(m[1..].map(&:to_i))
    end
  }.reduce(:*)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 1.913941025 secondes

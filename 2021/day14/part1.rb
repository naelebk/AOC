#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def solve(template, rules, steps)
  pair_counts = Hash.new(0)
  template.chars.each_cons(2) { |a, b| pair_counts[a + b] += 1 }
  steps.times do
    new_counts = Hash.new(0)
    pair_counts.each do |pair, count|
      inserted = rules[pair]
      if inserted
        new_counts[pair[0] + inserted] += count
        new_counts[inserted + pair[1]] += count
      else
        new_counts[pair] += count
      end
    end
    pair_counts = new_counts
  end
  letters = Hash.new(0)
  pair_counts.each { |pair, count| letters[pair[0]] += count }
  letters[template[-1]] += 1
  counts = letters.values
  counts.max - counts.min
end

Utils.time {
  YEAR = 2021
  DAY = 14
  LEVEL = 1

  template, pairs = Utils.read_blocks("day14-input.txt")
  template = template.first
  pairs = pairs.map {|pair| pair.split('->').map(&:strip) }.to_h
  sum = solve(template, pairs, 10)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.001409882 secondes
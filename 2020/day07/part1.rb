#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def find_bag(needle, key, input, memo = {})
  return memo[key] if memo.key?(key)
  memo[key] = input.fetch(key, []).any? do |content|
    content.any? { |color, _| color == needle || find_bag(needle, color, input, memo) }
  end
end

Utils.time {
  YEAR = 2020
  DAY = 7
  LEVEL = 1

  input = Hash.new { |h, k| h[k] = [] }
  Utils.read_lines('day07-input.txt').each do |line|
    parent, rest = line.strip.split(" bags contain ", 2)
    next if rest.nil? || rest.start_with?("no other bags")
    rest.scan(/(\d+) ([a-z]+ [a-z]+) bags?/).each do |count, color|
      input[parent] << { color => count.to_i }
    end
  end

  memo = {}
  sum = input.keys.count { find_bag("shiny gold", _1, input, memo)}
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.003313431 secondes
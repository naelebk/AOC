#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def count_inside(key, input, memo = {})
  return memo[key] if memo.key?(key)
  memo[key] = input.fetch(key, []).sum do |content|
    content.sum { |color, count| count + count * count_inside(color, input, memo) }
  end
end

Utils.time {
  YEAR = 2020
  DAY = 7
  LEVEL = 2

  input = Hash.new { |h, k| h[k] = [] }
  Utils.read_lines('day07-input.txt').each do |line|
    parent, rest = line.strip.split(" bags contain ", 2)
    next if rest.nil? || rest.start_with?("no other bags")
    rest.scan(/(\d+) ([a-z]+ [a-z]+) bags?/).each do |count, color|
      input[parent] << { color => count.to_i }
    end
  end

  sum = count_inside("shiny gold", input)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.003329009 secondes
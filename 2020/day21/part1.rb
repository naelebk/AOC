#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def parse_input(line)
  food, allergens = line.split('(').map(&:strip)
  [food.split(' ').map(&:strip), allergens.split(')').first.split(',').join.split(' ')[1..]]
end

def count_safe_ingredients(input)
  candidates = {}
  input.each do |ingredients, allergens|
    allergens.each do |allergen|
      candidates[allergen] = candidates.key?(allergen) ? candidates[allergen] & ingredients : ingredients
    end
  end
  dangerous = candidates.values.flatten.uniq
  input.sum { |ingredients, _| (ingredients - dangerous).size }
end


Utils.time {
  YEAR = 2020
  DAY = 21
  LEVEL = 1

  input = Utils.read_lines('day21-input.txt').map { parse_input(_1) }
  sum = count_safe_ingredients(input)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.001478826 secondes

#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def parse_input(line)
  food, allergens = line.split('(').map(&:strip)
  [food.split(' ').map(&:strip), allergens.split(')').first.split(',').join.split(' ')[1..]]
end

def get_allergens(input)
  candidates = {}
  input.each do |ingredients, allergens|
    allergens.each do |allergen|
      candidates[allergen] = candidates.key?(allergen) ? candidates[allergen] & ingredients : ingredients.dup
    end
  end
  found = {}
  until candidates.empty?
    allergen, ingredients = candidates.find { |_, list| list.size == 1 }
    ingredient = ingredients.first
    found[allergen] = ingredient
    candidates.delete(allergen)
    candidates.each_value { |list| list.delete(ingredient) }
  end
  found.sort.map(&:last).join(',')
end


Utils.time {
  YEAR = 2020
  DAY = 21
  LEVEL = 2

  input = Utils.read_lines('day21-input.txt').map { parse_input(_1) }
  sum = get_allergens(input)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.001212063 secondes

#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def get_error(rules, value)
  condition = rules.each_key.map do |key|
    current = rules[key]
    next if current.nil?
    cond = current.all? do |(left,right)|
      left,right=right,left if left>right
      !value.between?(left,right)
    end
    cond == true
  end
  condition.all? { _1 == true} ? value : nil
end

def errors(rules,nearby)
  res = []
  nearby.each do |nbt|
    nbt.each do |value|
      current = get_error(rules,value)
      res << current unless current.nil?
    end
  end
  res.reduce(:+)
end

Utils.time {
  YEAR = 2020
  DAY = 16
  LEVEL = 1

  rules,numbers,nearby = Utils.read_blocks('day16-input.txt')
  rules = rules.to_h do |rule|
    left,right = rule.split(':').map{_1.split('or').map(&:strip)}
    [left.first,right.map{|array| array.split('-').map(&:to_i)}]
  end
  numbers = numbers.last.split(',').map(&:to_i)
  nearby = nearby[1..].map{_1.split(',').map(&:to_i)}
  
  sum = errors(rules,nearby)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.027571231 secondes
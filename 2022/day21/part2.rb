#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def digit?(char) = char.match?(/-?\d+/)

def value(name, jobs, memo)
  return memo[name] if memo.key?(name)
  return memo[name] = nil if name == 'humn'
  job = jobs[name]
  return memo[name] = job if job.is_a?(Integer)
  left, operand, right = job
  l = value(left, jobs, memo)
  r = value(right, jobs, memo)
  memo[name] = l.nil? || r.nil? ? nil : l.send(operand, r)
end

Utils.time {
  YEAR = 2022
  DAY = 21
  LEVEL = 2

  input = Utils.read_csv('day21-input.txt', ':').map { |array|
    array.map(&:strip)
  }.map {
    [_1, digit?(_2) ? _2.to_i : _2]
  }
  jobs = input.map { |(monkey, op)|
    [monkey, op.is_a?(Integer) ? op : op.match(/([a-z]{4})\s([-+*\/])\s([a-z]{4})/)[1..]]
  }.to_h
  memo = {}
  left, _, right = jobs['root']
  left_value = value(left, jobs, memo)
  right_value = value(right, jobs, memo)
  name, target = left_value.nil? ? [left, right_value] : [right, left_value]
  until name == 'humn'
    l, operand, r = jobs[name]
    l_value = value(l, jobs, memo)
    r_value = value(r, jobs, memo)
    if l_value.nil?
      target = 
      case operand
      when '+' then target - r_value
      when '-' then target + r_value
      when '*' then target / r_value
      when '/' then target * r_value
      end
      name = l
    else
      target = 
      case operand
      when '+' then target - l_value
      when '-' then l_value - target
      when '*' then target / l_value
      when '/' then l_value / target
      end
      name = r
    end
  end
  sum = target
  
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.011244258 secondes
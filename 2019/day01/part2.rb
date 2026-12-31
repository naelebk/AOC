#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def do_operation(int)
  (int / 3) - 2
end

def do_fuel(mass)
  total = 0
  fuel = do_operation(mass)
  while fuel > 0
    total += fuel
    fuel = do_operation(fuel)
  end
  total
end

Utils.time {
  YEAR = 2019
  DAY = 1
  LEVEL = 2

  sum = Utils.read_numbers('day01-input.txt').map { do_fuel(_1) }.sum
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 6.9061e-05 secondes

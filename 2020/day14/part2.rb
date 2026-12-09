#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def inter(a, b)
  b1,f1=a
  b2,f2=b
  return nil if (b1^b2)&~(f1|f2) != 0
  [(b1&~f1) | (b2&~f2&f1), f1&f2]
end

def size(pattern) = 1 << pattern[1].to_s(2).count('1')

Utils.time {
  YEAR = 2020
  DAY = 14
  LEVEL = 2

  mask = nil
  writes = []
  sum = 0

  Utils.read_lines('day14-input.txt')
  .map {_1.split('=').map(&:strip)}
  .each do |(left,right)|
    if left == 'mask'
      mask = right
      next
    end
    address = left.match(/mem\[(\d+)\]/)[1].to_i
    floating = mask.tr('01', '00').tr('X', '1').to_i(2)
    base = (address|mask.tr('X', '0').to_i(2))&~floating
    writes << [[base,floating],right.to_i]
  end

  claimed = []
  writes.reverse_each do |pattern, value|
    covered = claimed.sum{|e, s| (i = inter(pattern, e)) ? s*size(i) : 0}
    sum += value*(size(pattern) - covered)
    claimed += claimed.filter_map {|e, s| (i = inter(pattern, e)) && [i,-s]}
    claimed << [pattern,1]
  end
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.033755071 secondes
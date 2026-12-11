#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def valid_value?(rules, value)
  rules.each_value.any? do |ranges|
    ranges.any? {|(left, right)| value.between?(left, right)}
  end
end

def valid_tickets(rules, nearby)
  nearby.select {|ticket| ticket.all? {valid_value?({x: rules.values.flatten(1) },_1)}}
end

def candidates(rules, tickets)
  (0...tickets.first.size).map do |col|
    rules.select do |_, ranges|
      tickets.all? do |ticket|
        ranges.any? do |(left, right)|
          ticket[col].between?(left, right)
        end
      end
    end.keys
  end
end

def assign_fields(cands)
  found = {}
  (0...cands.size).sort_by{cands[_1].size}.each do |col|
    found[col] = (cands[col] - found.values).first
  end
  found
end

Utils.time {
  YEAR = 2020
  DAY = 16
  LEVEL = 2

  rules, numbers, nearby = Utils.read_blocks('day16-input.txt')
  rules = rules.to_h do |rule|
    name, ranges = rule.split(': ')
    [name, ranges.split(' or ').map { _1.split('-').map(&:to_i) }]
  end
  numbers = numbers.last.split(',').map(&:to_i)
  nearby = nearby[1..].map { _1.split(',').map(&:to_i) }

  tickets = valid_tickets(rules, nearby)
  found = assign_fields(candidates(rules, tickets))
  sum = found.select { |_, name| name.start_with?('departure') }.keys.map { numbers[_1] }.reduce(:*)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.023499646 secondes
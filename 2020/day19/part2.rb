#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def parse_rules(lines)
  lines.to_h do |line|
    id, body = line.split(': ')
    if id.to_i == 8
      line = "8: 42 | 42 8"
      id, body = line.split(': ')
    elsif id.to_i == 11
      line = "11: 42 31 | 42 11 31"
      id, body = line.split(': ')
    end
    if body.start_with?('"')
      [id.to_i, body.delete('"')]
    else
      [id.to_i, body.split(' | ').map { |alternative| alternative.split.map(&:to_i) }]
    end
  end
end

def match(rules, rule_id, message, start)
  rule = rules[rule_id]
  return message[start] == rule ? [start + 1] : [] if rule.is_a?(String)
  rule.flat_map do |sequence|
    sequence.reduce([start]) do |positions, sub_rule|
      positions.flat_map { |position| match(rules, sub_rule, message, position) }
    end
  end.uniq
end

def valid?(rules, message) = match(rules, 0, message, 0).include?(message.size)

Utils.time {
  YEAR = 2020
  DAY = 19
  LEVEL = 2

  rules, messages = Utils.read_blocks('day19-input.txt')
  rules = parse_rules(rules)
  sum = messages.count {|message| valid?(rules, message)}
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.226139183 secondes

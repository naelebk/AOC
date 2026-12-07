#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

KEYS = ["byr", "iyr", "eyr", "hgt", "hcl", "ecl", "pid", "cid"]

def valid?(passport) = KEYS.all? { |key| next true if key == "cid"; passport.key?(key) }

Utils.time {
  YEAR = 2020
  DAY = 4
  LEVEL = 1

  sum = Utils.read_blocks("day04-input.txt")
        .map { |block| Array(block).join(' ').split.map { _1.split(':') }.to_h}
        .count {|passport| valid?(passport)}
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.003875427 secondes
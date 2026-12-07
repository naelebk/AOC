#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

KEYS = ["byr", "iyr", "eyr", "hgt", "hcl", "ecl", "pid", "cid"]

def valid_year?(byr, min, max)
  return false unless byr.size == 4
  return false unless byr.match?(/\A-?\d+\z/)
  byr.to_i.between?(min, max)
end

def valid?(passport)
  KEYS.all? {|key|
    next true if key == "cid"
    next false unless passport.key?(key)
    if key.match?(/\A[bie]yr\z/)
      case key
      when "byr"
        next true if valid_year?(passport[key], 1920, 2002)
      when "iyr"
        next true if valid_year?(passport[key], 2010, 2020)
      when "eyr"
        next true if valid_year?(passport[key], 2020, 2030)
      else
        next false
      end
    end
    if key == "hgt"
      type = passport[key][-2..]
      value = passport[key][...-2].to_i
      case type
      when "cm"
        next true if value.between?(150,193)
      when "in"
        next true if value.between?(59,76)
      else
        next false
      end
    end
    if key == "hcl"
      next true if passport[key].match?(/#[0-9a-f]{6}/)
    end
    if key == "ecl"
      next true if passport[key].match?(/\A(amb|blu|brn|gry|grn|hzl|oth)\z/)
    end
    if key == "pid"
      next true if passport[key].match?(/\A[0-9]{9}\z/)
    end
    false
  }
end

Utils.time {
  YEAR = 2020
  DAY = 4
  LEVEL = 2

  sum = Utils.read_blocks("day04-input.txt")
        .map { |block| Array(block).join(' ').split.map { _1.split(':') }.to_h}
        .count {|passport| valid?(passport)}
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.002412393 secondes
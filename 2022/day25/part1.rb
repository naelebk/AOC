#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

SNAFU_DIGITS = {'2' => 2,'1' => 1,'0' => 0,'-' => -1,'=' => -2}

def build_decimal_from_snafu(snafu)
  snafu.each_char.reduce(0) { |sum, char| sum * 5 + SNAFU_DIGITS[char] }
end

def build_snafu_from_decimal(number)
  return '0' if number == 0
  result = ''
  while number != 0
    remainder = (number + 2) % 5 - 2
    result.prepend(SNAFU_DIGITS.key(remainder))
    number = (number - remainder) / 5
  end
  result
end

Utils.time {
  YEAR = 2022
  DAY = 25
  LEVEL = 1

  sum = build_snafu_from_decimal(
    Utils.read_lines('day25-input.txt').map { build_decimal_from_snafu(_1) }.sum
  )
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.000898244 secondes
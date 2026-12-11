#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

Utils.time {
  YEAR = 2026
  DAY = 11
  LEVEL = 1

  acc = 2026
  # c'est presque de la triche mdrrrr mais je joue le temps à fond :)
  Utils.read_lines('day11-input.txt').reject(&:empty?).each {|line|eval(line)}
  puts acc
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, acc, cookie)
}
# Execution: 0.000652927 secondes
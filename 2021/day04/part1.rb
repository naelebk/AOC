#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def full_line?(lines) = lines.any? { |line| line.all? { |cell| cell[:marked] } }
def win?(bingo) = full_line?(bingo) || full_line?(Utils.transpose_grid(bingo))
def get_winner(bingos) = bingos.find { |bingo| win?(bingo) }

def mark_bingo(bingo, number)
  bingo.each do |line|
    line.each { |cell| cell[:marked] = true if cell[:number] == number }
  end
end

def unmarked_sum(bingo) = bingo.flatten.reject { |cell| cell[:marked] }.sum { |cell| cell[:number] }

Utils.time {
  YEAR = 2021
  DAY = 4
  LEVEL = 1

  input = Utils.read_blocks('day04-input.txt')
  numbers = input.shift.first.split(',').map(&:to_i)
  bingos = input.map do |array|
    array.map do |element|
      element.strip.split(' ').map(&:to_i).map { |number| { number: number, marked: false } }
    end
  end

  sum = 0
  numbers.each do |number|
    bingos.each { |bingo| mark_bingo(bingo, number) }
    winner = get_winner(bingos)
    next unless winner
    sum = unmarked_sum(winner) * number
    break
  end
  
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.006738642 secondes
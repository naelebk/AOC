#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

FACING = {
  'E' => 0,
  'S' => 90,
  'W' => 180,
  'N' => 270
}

FORWARD = {
  'E' => 'east',
  'S' => 'south',
  'W' => 'west',
  'N' => 'north'
}

def moove(moove, facing, east, west, north, south)
  action = moove[0]
  value = moove[1..].to_i
  case action
  when 'L'
    facing = FACING.key((FACING[facing] - value)%360)
  when 'R'
    facing = FACING.key((FACING[facing] + value)%360)
  when 'F'
    eval("#{FORWARD[facing]} += #{value}")
  else
    eval("#{FORWARD[action]} += #{value}")
  end
  [facing, east, west, north, south]
end

Utils.time {
  YEAR = 2020
  DAY = 12
  LEVEL = 1

  current_facing = "E"
  east, west, north, south = [0] * 4

  Utils.read_lines('day12-input.txt').each do |moove|
    current_facing, east, west, north, south = moove(moove, current_facing, east, west, north, south)
  end

  sum = Utils.manhattan([east,west],[north,south])
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.002654697 secondes
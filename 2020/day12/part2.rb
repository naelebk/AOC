#!/usr/bin/env ruby
# part2.rb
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

def moove(moove, waypoint, ship)
  action = moove[0]
  value = moove[1..].to_i
  case action
  when 'L'
    waypoint = waypoint.to_h {|dir, amount| [FACING.key((FACING[dir] - value) % 360), amount]}
  when 'R'
    waypoint = waypoint.to_h {|dir, amount| [FACING.key((FACING[dir] + value) % 360), amount]}
  when 'F'
    waypoint.each { |dir, amount| ship[dir] += amount * value }
  else
    waypoint[action] += value
  end
  [waypoint, ship]
end

Utils.time {
  YEAR = 2020
  DAY = 12
  LEVEL = 2

  waypoint = {'E'=> 10,'S' => 0,'W' => 0,'N' => 1}
  ship = {'E' => 0,'S' => 0,'W' => 0,'N' => 0}

  Utils.read_lines('day12-input.txt').each do |moove|
    waypoint, ship = moove(moove, waypoint, ship)
  end
  
  sum = Utils.manhattan([ship['E'],ship['W']],[ship['N'],ship['S']])
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.00074263 secondes
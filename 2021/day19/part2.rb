#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

class Array
  def tail = drop(1)
end

Utils.time {
  YEAR = 2021
  DAY = 19
  LEVEL = 2

  input = Utils.read_blocks('day19-sample-input.txt').map(&:tail).map {|array|
    array.map {|element| element.split(',').map(&:to_i) }
  }
  sum = 0

  #cookie = Utils.get_cookie
  #Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}

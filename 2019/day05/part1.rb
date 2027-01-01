#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def get_diagnostic_code(codes)
  inp = 1
  i = 0
  outputs = []
  loop do
    opcode = codes[i] % 100
    modes = (codes[i] / 100).digits
    3.times { modes << 0 }
    refs = modes.map.with_index do |m, idx|
      address = i + idx + 1
      m == 1 ? address : codes[address]
    end
    case opcode
    when 1
      codes[refs[2]] = codes[refs[0]] + codes[refs[1]]
      i += 4
    when 2
      codes[refs[2]] = codes[refs[0]] * codes[refs[1]]
      i += 4
    when 3
      codes[refs[0]] = inp
      i += 2
    when 4
      outputs << codes[refs[0]]
      i += 2
    when 99
      break
    else
      raise "opcode inconnu #{opcode} en position #{i}"
    end
  end
  outputs.last
end

Utils.time {
  YEAR = 2019
  DAY = 5
  LEVEL = 1

  sum = get_diagnostic_code(Utils.read_int_list('day05-input.txt'))
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.000148348 secondes

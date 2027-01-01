#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

INP = 5

def get_diagnostic_code(codes, inp: INP)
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
    when 5
      i = codes[refs[0]] != 0 ? codes[refs[1]] : i + 3
    when 6
      i = codes[refs[0]] == 0 ? codes[refs[1]] : i + 3
    when 7
      codes[refs[2]] = codes[refs[0]] < codes[refs[1]] ? 1 : 0
      i += 4
    when 8
      codes[refs[2]] = codes[refs[0]] == codes[refs[1]] ? 1 : 0
      i += 4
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
  LEVEL = 2

  sum = get_diagnostic_code(Utils.read_int_list('day05-input.txt'))
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.000185315 secondes

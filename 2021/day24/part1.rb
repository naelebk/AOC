#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

def digit?(char) = char.match?(/-?\d+/)

def operation(line, hash, current_result, digits)
  op, a, b = line
  if op == 'inp'
    hash[a] = digits.first
    return [hash, digits.first, digits.drop(1)]
  end
  raise ArgumentError if b.nil?
  operand = digit?(b.to_s) ? b : hash[b]
  if op == 'eql'
    res = hash[a] == operand ? 1 : 0
    hash[a] = res
    return [hash, res, digits]
  end
  raise ArgumentError if operand == 0 && (op == 'div' || op == 'mod')
  # on suppose à partir de là que b n'est pas nil
  res =
  case op
  when 'add' then hash[a]+operand
  when 'mul' then hash[a]*operand
  when 'div' then hash[a].abs/operand.abs * (hash[a]*operand<=>0)
  when 'mod' then hash[a]%operand
  else raise ArgumentError, "operation inconnue : #{op}"
  end
  hash[a] = res
  [hash, res, digits]
end

def step(block, z, digit)
  hash = { 'w' => 0, 'x' => 0, 'y' => 0, 'z' => z }
  digits = [digit]
  current_result = nil
  block.each do |line|
    hash, current_result, digits = operation(line, hash, current_result, digits)
  end
  hash['z']
end

def search(blocks, k, z, pops_left, memo)
  return z == 0 ? [] : nil if k == blocks.size
  return nil if z >= 26**pops_left[k]
  key = [k, z]
  return memo[key] if memo.key?(key)
  9.downto(1) do |d|
    rest = search(blocks, k + 1, step(blocks[k], z, d), pops_left, memo)
    return memo[key] = [d] + rest if rest
  end
  memo[key] = nil
end

Utils.time {
  YEAR = 2021
  DAY = 24
  LEVEL = 1

  input = Utils.read_lines('day24-input.txt').map {|element|
    element.split(' ').map {|el| digit?(el) ? el.to_i : el}
  }
  blocks = input.each_slice(18).to_a
  pops_left = Array.new(blocks.size + 1, 0)
  (blocks.size - 1).downto(0) do |k|
    pops_left[k] = pops_left[k + 1] + (blocks[k][4] == ['div', 'z', 26] ? 1 : 0)
  end

  best = search(blocks, 0, 0, pops_left, {})
  sum = best.join.to_i
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 8.024490558 secondes
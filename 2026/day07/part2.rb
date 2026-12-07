#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def find_position(input, target)
  pivots = {}
  input.each do |name, definitions|
    definitions.each do |kind, *args|
      case kind
      when :at
        coefs = {name=>1r}
        rhs = [args[0].to_r, args[1].to_r]
      when :from
        ref, dx, dy = args
        coefs = {name=>1r, ref=> -1r}
        rhs = [dx.to_r, dy.to_r]
      when :between
        coefs = Hash.new(0r)
        coefs[name] += 1r
        coefs[args[0]] -= 1r / 2
        coefs[args[1]] -= 1r / 2
        coefs = coefs.reject {|_, v| v == 0}
        rhs = [0r, 0r]
      end

      pivots.each do |var, (pcoefs, prhs)|
        next unless coefs.key?(var)
        f = coefs[var]
        pcoefs.each {|k, v| coefs[k] =(coefs[k] || 0r) - f*v}
        rhs = [rhs[0] - f * prhs[0], rhs[1] - f * prhs[1]]
        coefs.delete_if {|_, v|v == 0}
      end

      next if coefs.empty?

      var = coefs.keys.first
      f = coefs[var]
      coefs = coefs.transform_values {_1 / f}
      rhs = [rhs[0] / f, rhs[1] / f]

      pivots.each_value do |(pcoefs, prhs)|
        next unless pcoefs.key?(var)
        g = pcoefs[var]
        coefs.each { |k, v| pcoefs[k] = (pcoefs[k] || 0r) - g * v }
        prhs[0] -= g*rhs[0]
        prhs[1] -= g*rhs[1]
        pcoefs.delete_if {|_, v|v == 0}
      end
      pivots[var] = [coefs, rhs]
    end
  end

  coefs, rhs = pivots[target]
  return nil unless coefs && coefs.size == 1
  rhs.map(&:to_i)
end

Utils.time {
  YEAR = 2026
  DAY = 7
  LEVEL = 2

  input = {}
  # Il faut légèrement revoir l'input en pushant les index connus dans un tableau (et non seul)
  Utils.read_lines("day07-input.txt").each do |line|
    if (m = line.match(/\A([A-Z]+) is at (-?\d+),(-?\d+)\z/))
      (input[m[1]] ||= []) << [:at, m[2].to_i, m[3].to_i]
    elsif (m = line.match(/\A([A-Z]+) is ([+-]\d+),([+-]\d+) from ([A-Z]+)\z/))
      (input[m[1]] ||= []) << [:from, m[4], m[2].to_i, m[3].to_i]
    elsif (m = line.match(/\A([A-Z]+) is between ([A-Z]+) and ([A-Z]+)\z/))
      (input[m[1]] ||= []) << [:between, m[2], m[3]]
    end
  end
  res = find_position(input, "X").join(',')
  puts res
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, res, cookie)
}
# Execution: 0.050924855 secondes
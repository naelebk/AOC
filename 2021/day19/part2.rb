#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

class Array
  def tail = drop(1)
end

def build_orientations
  [0, 1, 2].permutation.flat_map do |perm|
    [1, -1].repeated_permutation(3).filter_map do |signs|
      inversions = perm.combination(2).count { |a, b| a > b }
      det = (inversions.even? ? 1 : -1) * signs.reduce(:*)
      [perm, signs] if det == 1
    end
  end
end
ORIENTATIONS = build_orientations

def rotate(point, orientation)
  perm, signs = orientation
  (0..2).map { |k| point[perm[k]] * signs[k] }
end

def votes(a, b) = a.flat_map { |xa, ya, za| b.map { |xb, yb, zb| [xa - xb, ya - yb, za - zb] } }.tally

def try_match(known, scanner)
  ORIENTATIONS.each do |o|
    turned = scanner.map { |p| rotate(p, o) }
    offset, count = votes(known, turned).max_by { |_, c| c }
    next if count < 12
    placed = turned.map { |x, y, z| [x + offset[0], y + offset[1], z + offset[2]] }
    return [placed, offset]
  end
  nil
end

def solve(scanners)
  known = scanners[0].dup
  todo = scanners.drop(1)
  positions = [[0, 0, 0]]
  until todo.empty?
    progress = false
    todo.dup.each do |s|
      res = try_match(known, s)
      next unless res
      placed, pos = res
      known |= placed
      positions << pos
      todo.delete(s)
      progress = true
    end
    abort '!!! BLOQUÉE !!!' unless progress
  end
  [known.size, positions]
end

def manhattan(p, q) = p.zip(q).sum {|a, b|(a - b).abs}

Utils.time {
  YEAR = 2021
  DAY = 19
  LEVEL = 2

  input = Utils.read_blocks('day19-input.txt').map(&:tail).map {|array|
    array.map {|element| element.split(',').map(&:to_i) }
  }
  _, positions = solve(input)
  sum = positions.combination(2).map {|p,q| manhattan(p,q)}.max
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 2.082290601 secondes
#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

TIME = {
  '|' => 2,
  '-' => 3,
  'F' => 5,
  '7' => 7,
  'L' => 11,
  'J' => 13
}

SHAPES = {
  '|' => [[0, -1], [0, 1]],
  '-' => [[-1, 0], [1, 0]],
  'F' => [[0, 1], [1, 0]],
  '7' => [[0, 1], [-1, 0]],
  'L' => [[0, -1], [1, 0]],
  'J' => [[0, -1], [-1, 0]]
}

DIRECTIONS = Utils.neighbors4(0,0)
NAMES = SHAPES.keys
# CONN est un masque des 4 directions où la forme s se connecte
CONN = NAMES.map {|name| SHAPES[name].sum {1 << DIRECTIONS.index(_1)}}
OPPOSITE = DIRECTIONS.map {|dx,dy| DIRECTIONS.index([-dx,-dy])}
BITS = (0...64).map {_1.to_s(2).count('1')}

def build_neighbors(walls,width,height)
  Array.new(width * height) do |i|
    y,x = i.divmod(width)
    DIRECTIONS.map do |dx,dy|
      nx = x + dx
      ny = y + dy
      next nil unless Utils.in_bounds?(nx,ny,width,height)
      walls[ny * width + nx] ? nil : ny*width + nx
    end
  end
end

def propagate(cands,walls,neighbors,queue)
  queued = {}
  queue.each { queued[_1] = true }
  until queue.empty?
    index = queue.pop
    queued.delete(index)
    next if walls[index]
    kept = cands[index]
    6.times do |shape|
      next if kept[shape] == 0
      compatible = (0...4).all? do |d|
        connects = CONN[shape][d] == 1
        other = neighbors[index][d]
        next !connects if other.nil?
        (0...6).any? {|o|cands[other][o] == 1 && (CONN[o][OPPOSITE[d]]== 1) ==connects}
      end
      kept&=~(1 << shape) unless compatible
    end
    next if kept == cands[index]
    return false if kept == 0
    cands[index] = kept
    neighbors[index].each do |other|
      next if other.nil? || queued[other]
      queued[other] = true
      queue << other
    end
  end
  true
end

def short_loop?(cands,walls,neighbors,total)
  seen = Array.new(cands.size, false)
  cands.each_index do |start|
    next if seen[start] || walls[start] || BITS[cands[start]] != 1
    seen[start] = true
    size= 1
    closed = false
    dirs = (0...4).select {CONN[cands[start].bit_length-1][_1] == 1}
    dirs.each_with_index do |first,k|
      current = start
      dir = first
      loop do
        nxt = neighbors[current][dir]
        break if nxt.nil? || BITS[cands[nxt]] != 1
        if nxt == start
          closed = true if k == 0
          break
        end
        break if seen[nxt]
        seen[nxt] = true
        size += 1
        shape = cands[nxt].bit_length - 1
        back = OPPOSITE[dir]
        dir = (0...4).find {CONN[shape][_1] == 1 && _1 != back}
        current = nxt
      end
    end
    return true if closed && size < total
  end
  false
end

def solve(cands,walls,neighbors,total)
  return nil if short_loop?(cands,walls,neighbors,total)
  open = cands.each_index.select {!walls[_1] && BITS[cands[_1]] > 1}
  return cands if open.empty?
  index = open.min_by {[BITS[cands[_1]], _1]}
  6.times do |shape|
    next if cands[index][shape] == 0
    attempt = cands.dup
    attempt[index] = 1 << shape
    next unless propagate(attempt,walls,neighbors,neighbors[index].compact + [index])
    result = solve(attempt,walls,neighbors,total)
    return result if result
  end
  nil
end

def print_time(cells,width)
  total = 0
  cells.each_with_index do |bits,index|
    next if bits == 0
    y,x = index.divmod(width)
    total+= TIME[NAMES[bits.bit_length - 1]]*(1 + y + 1000*x)
  end
  total
end

Utils.time {
  YEAR = 2026
  DAY = 9
  LEVEL = 2

  grid = Utils.read_matrix('day09-input.txt')
  height, width = Utils.get_size_of_grid(grid)
  flat = grid.flatten
  walls = flat.map {_1 == '#'}
  neighbors = build_neighbors(walls,width,height)
  cands = flat.map {|tile|tile == '.' ? 63 : (tile == '#' ? 0 : 1 << NAMES.index(tile))}
  total = walls.count(false)
  propagate(cands,walls,neighbors,(0...cands.size).to_a)
  cells = solve(cands,walls,neighbors,total)
  
  sum = print_time(cells,width)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 7.602752039 secondes
# Clairement le puzzle le plus difficile pour le moment...
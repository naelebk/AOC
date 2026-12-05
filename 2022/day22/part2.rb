#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

DIRS = [[0, 1], [1, 0], [0, -1], [-1, 0]]

def get_next_direction(current_direction, symbol)
  return (current_direction - 1) % 4 if symbol == 'L'
  return (current_direction + 1) % 4 if symbol == 'R'
  current_direction
end

def inside?(grid, y, x, height, width)
  y.between?(0, height - 1) && x.between?(0, width - 1) && grid[y][x] != ' '
end

def neg(v) = v.map(&:-@)
def dot(a, b) = a.zip(b).sum { |p, q| p * q }

def build_frames(grid, size)
  faces = []
  (0...grid.size / size).each do |fy|
    (0...grid[0].size / size).each do |fx|
      faces << [fy, fx] if grid[fy * size][fx * size] != ' '
    end
  end
  frames = { faces.first => { n: [0, 0, 1], r: [1, 0, 0], d: [0, 1, 0] } }
  queue = [faces.first]
  until queue.empty?
    fy, fx = queue.shift
    f = frames[[fy, fx]]
    DIRS.each_with_index do |(dy, dx), dir|
      neighbour = [fy + dy, fx + dx]
      next unless faces.include?(neighbour) && !frames.key?(neighbour)
      frames[neighbour] = 
      case dir
      when 0 then { n: f[:r], r: neg(f[:n]), d: f[:d] }
      when 1 then { n: f[:d], r: f[:r], d: neg(f[:n]) }
      when 2 then { n: neg(f[:r]), r: f[:n], d: f[:d] }
      else { n: neg(f[:d]), r: f[:r], d: f[:n] }
      end
      queue << neighbour
    end
  end
  frames
end

def wrap(frames, size, y, x, dir)
  f = frames[[y / size, x / size]]
  v = 
  case dir
  when 0 then f[:r]
  when 1 then f[:d]
  when 2 then neg(f[:r])
  else neg(f[:d])
  end
  u = 2 * (x % size) - (size - 1)
  w = 2 * (y % size) - (size - 1)
  point = (0..2).map { |k| size * f[:n][k] + u * f[:r][k] + w * f[:d][k] }
  target = (0..2).map { |k| point[k] + v[k] - f[:n][k] }
  (gy, gx), g = frames.find { |_, frame| frame[:n] == v }
  ny = gy * size + (dot(target, g[:d]) + size - 1) / 2
  nx = gx * size + (dot(target, g[:r]) + size - 1) / 2
  new_dir = [g[:r], g[:d], neg(g[:r]), neg(g[:d])].index(neg(f[:n]))
  [ny, nx, new_dir]
end

def get_next_tile(grid, frames, size, y, x, direction, height, width)
  dy, dx = DIRS[direction]
  return [y + dy, x + dx, direction] if inside?(grid, y + dy, x + dx, height, width)
  wrap(frames, size, y, x, direction)
end

Utils.time {
  YEAR = 2022
  DAY = 22
  LEVEL = 2

  map_lines, path = Utils.read_blocks('day22-input.txt')
  width = map_lines.map(&:size).max
  grid = map_lines.map { |line| line.ljust(width).chars }
  instructions = path.first.scan(/\d+|[LR]/).map { |token| token.match?(/\d/) ? token.to_i : token }
  height, width = Utils.get_size_of_grid(grid)
  size = Math.sqrt(grid.sum { |row| row.count { |c| c != ' ' } } / 6).to_i
  frames = build_frames(grid, size)
  y, x = Utils.find_in_grid('.', grid)
  current_dir = 0
  instructions.each do |instruction|
    if instruction.is_a?(Integer)
      instruction.times do
        ny, nx, ndir = get_next_tile(grid, frames, size, y, x, current_dir, height, width)
        break if grid[ny][nx] == '#'
        y = ny
        x = nx
        current_dir = ndir
      end
    else
      current_dir = get_next_direction(current_dir, instruction)
    end
  end
  sum = 1000 * (y + 1) + 4 * (x + 1) + current_dir
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.01434412 secondes
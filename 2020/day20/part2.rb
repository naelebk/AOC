#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

# chaque grille fait 10x10 (donc on peut le mettre dans une constante)
HEIGHT = 10
WIDTH = 10

# le monstre en décalages [ligne, colonne] depuis son coin haut gauche
SEA_MONSTER = [
  '                  # ',
  '#    ##    ##    ###',
  ' #  #  #  #  #  #   '
].each_with_index.flat_map do |line, y|
  line.each_char.with_index.filter_map { |char, x| [y, x] if char == '#' }
end

MONSTER_HEIGHT = 3
MONSTER_WIDTH = 20

def parse_input(input)
  tile_id = input.shift.split(' ').last.split(':').first.to_i
  grid = Array.new(input.size)
  input.each_with_index do |line, j|
    chars = line.chars
    grid[j] = Array.new(chars.size)
    chars.each_with_index do |element, i|
      grid[j][i] = element
    end
  end
  [tile_id, grid]
end

def get_edges(grid) = [grid[0].join, grid[HEIGHT - 1].join, grid.map { _1[0] }.join, grid.map { _1[WIDTH - 1] }.join]
def normalize(edge) = [edge, edge.reverse].min
def rotate(grid) = grid.transpose.map(&:reverse)
def flip(grid) = grid.map(&:reverse)

# les 8 orientations possibles : 4 rotations avec et sans retournement
def orientations(grid)
  variants = []
  [grid, flip(grid)].each do |base|
    current = base
    4.times do
      variants << current
      current = rotate(current)
    end
  end
  variants
end

def assemble(tiles)
  edges = tiles.transform_values { |grid| get_edges(grid).map { |edge| normalize(edge) } }
  counts = edges.values.flatten.tally
  owners = Hash.new { |hash, key| hash[key] = [] }
  edges.each { |id, tile_edges| tile_edges.each { |edge| owners[edge] << id } }

  size = Integer.sqrt(tiles.size)
  corner = edges.find { |_, tile_edges| tile_edges.count { |edge| counts[edge] == 1 } == 2 }.first
  first = orientations(tiles[corner]).find do |grid|
    edges_of = get_edges(grid)
    counts[normalize(edges_of[0])] == 1 && counts[normalize(edges_of[2])] == 1
  end

  placed = Array.new(size) { Array.new(size) }
  placed[0][0] = [corner, first]
  used = { corner => true }
  size.times do |row|
    size.times do |col|
      next if row == 0 && col == 0
      if col > 0
        wanted = get_edges(placed[row][col - 1][1])[3]
        side = 2
      else
        wanted = get_edges(placed[row - 1][0][1])[1]
        side = 0
      end
      id = owners[normalize(wanted)].find { |candidate| !used[candidate] }
      grid = orientations(tiles[id]).find { |oriented| get_edges(oriented)[side] == wanted }
      used[id] = true
      placed[row][col] = [id, grid]
    end
  end
  placed
end

def build_image(placed)
  placed.flat_map do |tile_row|
    (1...HEIGHT - 1).map do |y|
      tile_row.flat_map { |_, grid| grid[y][1...WIDTH - 1] }
    end
  end
end

def monster_cells(image)
  found = Set.new
  (0..image.size - MONSTER_HEIGHT).each do |y|
    (0..image[0].size - MONSTER_WIDTH).each do |x|
      next unless SEA_MONSTER.all? { |dy, dx| image[y + dy][x + dx] == '#' }
      SEA_MONSTER.each { |dy, dx| found << [y + dy, x + dx] }
    end
  end
  found
end

def roughness(image)
  total = image.sum { |row| row.count('#') }
  best = orientations(image).map { |oriented| monster_cells(oriented).size }.max
  total - best
end

Utils.time {
  YEAR = 2020
  DAY = 20
  LEVEL = 2

  input = Utils.read_blocks("day20-input.txt").to_h {|line| parse_input(line)}
  sum = roughness(build_image(assemble(input)))
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.019928435 secondes

#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

DIRECTIONS = Utils.neighbors4(0,0)
MAX_CELLS = 60 * 60
# c'est un peu de la triche (input regardé)... mais à partir de 60x60 je renvoie un bfs classique

def step(grid,robots,dy,dx)
  occupied = robots.to_set
  movers = robots.select{|y,x| grid[y+dy][x+dx] != '#'}
  loop do
    blocked = movers.select{|y,x| occupied.include?([y+dy,x+dx]) && !movers.include?([y+dy,x+dx])}
    break if blocked.empty?
    movers-=blocked
  end
  robots.map{|r| movers.include?(r) ? [r[0]+dy,r[1]+dx] : r}.sort
end

def bfs_fewest_instructions(grid)
  shelters = Utils.find_all_in_grid("S",grid).to_set
  start = Utils.find_all_in_grid("@",grid).sort
  seen = Set[start]
  frontier = [start]
  steps = 0
  until frontier.empty?
    return steps if frontier.any?{|state| state.all?{shelters.include?(_1)}}
    frontier = frontier.flat_map do |state|
      DIRECTIONS.map{|dy,dx| step(grid,state,dy,dx)}
    end.uniq.reject{seen.include?(_1)}
    seen.merge(frontier)
    steps+=1
  end
  nil
end

def build_moves(grid,width,height)
  Array.new(height * width) do |c|
    y,x = c.divmod(width)
    DIRECTIONS.map do |dy,dx|
      ny = y+dy
      nx = x+dx
      ny.between?(0,height-1)&&
      nx.between?(0,width-1)&&
      grid[ny][nx] != '#'?
      ny * width + nx : c
    end
  end
end

def step_fast(moves,robots,d)
  occupied = robots.to_set
  movers = robots.select{|c| moves[c][d]!=c}.to_set
  loop do
    blocked = movers.select do |c|
      t=moves[c][d]
      occupied.include?(t) && !movers.include?(t)
    end
    break if blocked.empty?
    movers-=blocked
  end
  robots.map{|c| movers.include?(c) ? moves[c][d] : c}.sort
end

def distances_to_shelters(grid,moves,width,height)
  dist = Array.new(height * width,Float::INFINITY)
  queue = Utils.find_all_in_grid("S",grid).map{|y,x| y * width + x}
  queue.each{|c| dist[c] = 0}
  until queue.empty?
    c = queue.shift
    DIRECTIONS.each_index do |d|
      n = moves[c][d]
      next if n == c || dist[n] != Float::INFINITY
      dist[n]=dist[c]+ 1
      queue << n
    end
  end
  dist
end

def determine_fewest_instructions(grid)
  height,width = Utils.get_size_of_grid(grid)
  return bfs_fewest_instructions(grid) if height * width > MAX_CELLS
  moves = build_moves(grid,width,height)
  dist = distances_to_shelters(grid,moves,width,height)
  start = Utils.find_all_in_grid("@",grid).map{|y,x| y*width + x}.sort
  bound = start.map{dist[_1]}.max
  return nil if bound == Float::INFINITY
  seen = {}
  search = nil
  search = lambda do |state,steps|
    h = state.map{dist[_1]}.max
    return 0 if h == 0
    return nil if steps+h > bound
    return nil if seen[state] && seen[state] <= steps
    seen[state] = steps
    DIRECTIONS.each_index do |d|
      nxt = step_fast(moves,state,d)
      next if nxt == state
      r = search.(nxt,steps + 1)
      return r + 1 if r
    end
    nil
  end
  loop do
    seen.clear
    result = search.(start,0)
    return result if result
    bound += 1
  end
end

Utils.time {
  YEAR = 2026
  DAY = 10
  LEVEL = 2

  input = Utils.read_blocks('day10-input.txt').map {|block| Array(block).map(&:chars)}
  sum = input.map {|grid|determine_fewest_instructions(grid)}.reduce(:*)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 47.941516196 secondes
# Pas la solution la plus difficile à réaliser algorithmiquement parlant
# En revanche mon PC a galéré, punaise !!!
# Au départ le code prenait plus de 10 minutes pour itérer sans donner le moindre résultat
# C'est à ce moment là que je me suis dit qu'il faut ruser un peu
# Donc j'ai refais mes fonctions en trichant un peu...
# Si les dimensions de la grille sont supérieures à 60x60, je fais un BFS classique
# Sinon, je détermine à partir des autres directions
# Dans ce cas de figure, on va dire que ça fonctionne "correctement"
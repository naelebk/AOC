#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

TRANSFORMS = [
  [1, 0, 0, 1],
  [0, -1, 1, 0],
  [-1, 0, 0, -1],
  [0, 1, -1, 0],
  [-1, 0, 0, 1],
  [1, 0, 0, -1],
  [0, 1, 1, 0],
  [0, -1, -1, 0]
]

def apply_transform(t, (x, y))
  a, b, c, d = t
  [a * x + b * y, c * x + d * y]
end

# on doit retourner une lambda fonction (je ne pensais pas faire cela un jour....) pour calculer dynamiquement les coordonnées selon un ID précis donné en paramètre (avec les variables calculées dans la fonction, précision !)
# (voir en fin de programme pour place.call(2026) pour trouver les coordonnées de l'ID 2026)
def orient(coords, targets)
  TRANSFORMS.each do |t|
    moved = targets.keys.to_h { |id| [id, apply_transform(t, coords[id])] }
    first = targets.keys.first
    dx = targets[first][0] - moved[first][0]
    dy = targets[first][1] - moved[first][1]
    next unless targets.all? { |id, (tx, ty)| moved[id] == [tx - dx, ty - dy] }
    return ->(id) { 
      x, y = apply_transform(t, coords[id])
      [x + dx, y + dy]
    }
  end
  nil
end

# un peu comme day3 mais cette fois-ci orienté graphe
def find_squares(graph)
  squares = {}
  graph.each do |a, neighbours|
    neighbours.each do |b|
      next unless b > a
      graph[b].each do |c|
        next if c == a
        graph[c].each do |d|
          next if d == b || d == a || !graph[d].include?(a)
          squares[[a, b, c, d].sort] ||= [a, b, c, d]
        end
      end
    end
  end
  squares.values
end

def unfold(graph)
  squares = find_squares(graph)
  by_edge = Hash.new { |h, k| h[k] = [] }
  squares.each {|sq|
    4.times {|i| by_edge[[sq[i], sq[(i + 1) % 4]].sort] << sq}
  }
  first = squares.first
  pos = {
    first[0]=>[0, 0],
    first[1]=>[1, 0],
    first[2]=>[1, 1],
    first[3]=>[0, 1]
  }
  placed = Set.new([first])
  queue = [first]
  around = ->(sq, node) {
    i = sq.index(node)
    [sq[(i - 1) % 4], sq[(i + 1) % 4]]
  }
  until queue.empty?
    sq = queue.shift
    4.times do |i|
      p, q = sq[i], sq[(i + 1) % 4]
      behind_q = sq[(i + 2) % 4]
      behind_p = sq[(i - 1) % 4]
      by_edge[[p, q].sort].each do |other|
        next if placed.include?(other)
        r = (around.(other, q) - [p]).first
        s = (around.(other, p) - [q]).first
        {
          r => pos[q].zip(pos[behind_q]).map {|a, b| a+a - b },
          s => pos[p].zip(pos[behind_p]).map {|a, b| a+a - b }
        }.each {|node, where|
          raise "ATTENTION GRAPHE INCOHÉRENT EN #{node} !!!" if pos.key?(node) && pos[node] != where
          pos[node] = where
        }
        placed << other
        queue << other
      end
    end
  end
  pos
end


Utils.time {
  YEAR = 2026
  DAY = 6
  LEVEL = 2

  input = Utils.read_csv("day06-input.txt", '-').map {|(left,right)|
    [left.to_i, right.split(',').map(&:to_i)]
  }
  graph = Utils.empty_graph
  input.each do |node, neighbours|
    neighbours.each do |n|
      graph[node] << n
      graph[n] << node
    end
  end

  # /!\ à partir d'ici on suppose que la taille des coordonnées et la taille du graphe sont identiques /!\
  # si les tailles ne sont pas identiques on est censé raise une exception, mais clairement pas le temps mdrrrr
  coords = unfold(graph)
  # coordonnées spécifiques de la consigne pour les IDs 1 2 et 3...
  targets = {
    1 => [47, 30],
    2 => [29, 59],
    3 => [56, 35]
  }
  place = orient(coords, targets)
  x, y = place.call(2026)
  sum = "#{x},#{y}"
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.027664797 secondes
# Partie 2 extrêmement difficile !!!!
#!/usr/bin/env ruby
# part1.rb
require_relative '../../utils.rb'

"""
Quelques remarques s'imposent pour ce dernier puzzle de 2026 :

la map est évidemment beaucoup trop grande pour pouvoir la construire et la stocker directement en mémoire (plusieurs milliers de milliards de cases)
Il fallait donc ruser... encore une fois...

Pour [justement :)] ne pas la construire, on résumé chaque bloc par les distances entre ses portes du bord
Étant donné que chaque salle dispose de 4 portes (une par côté) un BFS dans la grille de la salle donne la distance entre chaque paire de portes, et SEULEMENT celles qui sont reliées entre elles
Un bloc de niveau n+1 est en fait une grille de sous blocs de niveau n (d'après le plan récursif de sa salle...), ce qui veut dire que 2 sous-blocs voisin se touchent par leurs portes de même position et passer de l'une à l'autre coûte 1 pas
==> raison pour laquelle j'ai construit un graphe pondéré

Ensuite, j'utilise la fonction dijkstra que j'avais déjà implémenté dans ma librairie pour trouver les distances sur le bord du grand blocs (ça devient juste un résumé et donc tout le l'intérieur disparaît, ce qui est bien plus optimisé)

GG tout le monde :clap ! À l'année prochaine
"""

EXPANSIONS=8

def room_gadget(mundane)
  last = mundane.size-1
  graph = Utils.grid_to_graph(mundane.map(&:chars))
  doors = [
    [mundane[0].index('.'),0],
    [last,mundane.index{_1[last] == '.'}],
    [mundane[last].index('.'), last],
    [0, mundane.index {_1[0] == '.'}]
  ]
  doors.each_with_index.to_h do |door,side|
    dist = Utils.bfs_distances(graph, door)
    others = doors.each_with_index.filter_map {|other, s| [[s,0],dist[other]] if s != side && dist[other]}
    [[side,0], others.to_h]
  end
end

def combine(layout, gadgets, size)
  last = layout.size-1
  graph = Utils.empty_weighted_graph
  layout.each_with_index do |row,r|
    row.each_char.with_index do |type,c|
      gadgets[type].each do |(s,i),others|
        others.each do |(t,j),d|
          graph[[r,c,s,i]][[r,c,t,j]]=d
        end
      end
    end
  end
  graph.keys.each do |node|
    r,c,s,i=node
    nb = s == 1 ? [r,c+1,3,i] : (s == 2 ? [r+1,c,0,i] : nil)
    graph[node][nb] = graph[nb][node] = 1 if nb && graph.key?(nb)
  end
  # on ne garde que les portes qui sont situées sur le bord du grand bloc
  outer = graph.keys.filter_map do |node|
    r,c,s,i = node
    pos = [r == 0 && c, c == last && r, r == last && c, c == 0 && r][s]
    [node, [s, pos*size + i]] if pos
  end.to_h
  outer.to_h do |node, port|
    dist = Utils.full_dijkstra(graph,node)
    [port, outer.filter_map {|n2, p2| [p2,dist[n2]] if n2 != node && dist[n2] < Float::INFINITY}.to_h]
  end
end

Utils.time {
  YEAR = 2026
  DAY = 12
  LEVEL = 1

  rooms = Utils.read_blocks('day12-input.txt').reject(&:empty?).each_slice(3).to_h do |(name), layout, mundane|
    [name[/"(.)"/,1], [layout, mundane]]
  end
  width = rooms.values.first.first.size
  gadgets = rooms.transform_values{room_gadget(_1.last)}
  size = 1
  (EXPANSIONS + 1).times do
    gadgets = rooms.transform_values do |layout, _|
      combine(layout, gadgets, size)
    end
    size *= width
  end
  sum = gadgets['T']
        .select{|(s, _),_| s==3}
        .values
        .flat_map {|h|
          h.select{|(s, _),_| s==1}
          .values
        }
        .min
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 2.200990556 secondes
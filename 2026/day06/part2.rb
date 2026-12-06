#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

def vector(from, to) = [to[0] - from[0], to[1] - from[1]]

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

  corners = graph.keys.select { graph[_1].size == 2 }
  corner_a = corners.first
  dist_a = Utils.bfs_distances(graph, corner_a)
  corner_b = (corners - [corner_a]).min_by { dist_a[_1] }
  dist_b = Utils.bfs_distances(graph, corner_b)
  side = dist_a[corner_b]

  lights = [1, 2, 3, 2026]
  positions = lights.map { |light|
    row = (dist_a[light] + dist_b[light] - side) >> 1
    col = (dist_a[light] - dist_b[light] + side) >> 1
    [row, col]
  }
  sum = ""
  target_1, target_2, target_3 = [47, 30], [29, 59], [56, 35]
  # on essaie les 8 symétries du carré
  [false, true].product([1, -1], [1, -1]).each do |swap, row_sign, col_sign|
    light_1, light_2, light_3, light_2026 = positions.map { |row, col|
      swap ? [row_sign * col, col_sign * row] : [row_sign * row, col_sign * col]
    }
    next unless vector(light_1, light_2) == vector(target_1, target_2) && vector(light_1, light_3) == vector(target_1, target_3)

    dx, dy = vector(light_1, light_2026)
    sum = "#{target_1[0] + dx},#{target_1[1] + dy}"
    puts sum
    break
  end
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.00491433 secondes
"""
J'ai modifié ma partie2 suite à mon commit précédent
En fait, en discutant avec quelques personnes sur le problème , il y a une méthode bien plus simple (et même plus efficace...) pour trouver la solution
Il suffit au départ de faire 2 bfs_distances : un qui part du 1er coin, l'autre qui part du 2nd coin DE LA MÊME LIGNE
Ensuite, on se sert de ces 2 résultats pour trianguler la position des lumières 1,2 et 3, puis 2026
Pour finir, c'est une distance de manhattan (j'ai Utils.manhattan mais nous avons besoin des coordonnées) qui permet de trouver les coordoonnées de l'ID 2026
"""
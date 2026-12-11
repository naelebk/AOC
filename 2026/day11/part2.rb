#!/usr/bin/env ruby
# part2.rb
require_relative '../../utils.rb'

"""
Pour la partie 2, la méthode classique avec un set pour compter combien 
de point de départs peuvent produire l'ID 2026 ne fonctionne pas...
Avec la taille de l'input, la pile explose, et donc il faut trouver une autre solution.....

Pour ce faire, j'ai changé de méthode : je ne cherche plus les valeurs une par une, 
mais je compte directement combien d'IDs mènent à chaque valeur

Question: pourquoi est-ce plus rapide ?
Réponse ==> les lignes sont des fonctions par morceaux de pente +/- 1 donc le nombre
d'IDs qui mènent à 2026 peut doubler à chaque ligne
Tous les énumérer devient impossible sans un supercalculateur (millions de millards de possibilités)
Quand une ligne lui est appliquée, elle gagne au plus 4 changement de valeur (petite donc) même quand ses valeurs deviennent énormes

Remarque : pour jouer la rapidité, j'ai repris des fonctions que j'avais déjà développées dans le cadre de projets lors de mes études (c'était en Python mais comme Ruby est très proche de Python niveau syntaxe tout recopier n'a pas été trop long)
"""

class Array
  def second = self[1]
end

def at?(f,y)
  xs,vs = f
  vs[xs.bsearch_index{_1 > y} || xs.size]
end

def compress(xs,vs)
  nx =[]
  nv = [vs[0]]
  xs.each_with_index do |element,i|
    next if vs[i+1] == nv.last
    nx << element
    nv << vs[i+1]
  end
  [nx,nv]
end

def combine(f,g)
  xs = (f.first + g.first).uniq.sort
  vs = [yield(f[1][0],g[1][0])]
  xs.each{|x| vs << yield(at?(f,x),at?(g,x))}
  compress(xs,vs)
end

# fonction y -> f(phi(y)) où phi(y) = (y-b)*a avec a = 1 ou a = -1
def shift_or_mirror(f,a,b)
  xs,vs = f
  return [xs.map{_1 + b},vs] if a == 1
  [xs.reverse.map{b - _1 +1},vs.reverse]
end

def indicator(op,k)
  case op
  when '<' then [[k],[1,0]]
  when '>' then [[k+1],[0,1]]
  when '<=' then [[k+1],[1,0]]
  when '>=' then [[k],[0,1]]
  when '==' then [[k,k+1],[0,1,0]]
  when '!=' then [[k,k+1],[1,0,1]]
  end
end

Utils.time {
  YEAR = 2026
  DAY = 11
  LEVEL = 2

  count = [[],[1]]
  Utils.read_lines('day11-input.txt').reject(&:empty?).each do |line|
    expr,condition = line.match(/\Aacc = (.+?)(?: if (.+))?\z/).captures
    b = eval("acc = 0; #{expr}")
    a = eval("acc = 1; #{expr}") - b
    if condition.nil?
      count = shift_or_mirror(count,a,b)
      next
    end
    op,k = condition.match(/\Aacc\s*(<=|>=|==|!=|<|>)\s*(-?\d+)\z/).captures
    inside = indicator(op,k.to_i)
    outside = [inside.first, inside.second.map{1 - _1}]
    moved = shift_or_mirror(combine(count,inside) {|u,v|u*v}, a,b)
    kept = combine(count,outside) {|u,v| u *v}
    count = combine(moved,kept) {|u,v| u+v}
  end

  sum = at?(count,2026)
  puts sum
  cookie = Utils.get_cookie
  Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
}
# Execution: 0.011821908 secondes
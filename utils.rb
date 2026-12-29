require "set"
require "pqueue"
require "net/http"
require "uri"
require "openssl"

COLOR = {
  red: "\033[1;31m",
  green: "\033[1;32m",
  yellow: "\033[1;33m",
  blue: "\033[1;34m",
  cyan: "\033[1;36m",
  purple: "\033[1;35m",
  nc: "\033[0m"
}

COOKIE_PATH='/home/nael/Documents/AOC/.cookie.txt'

module Utils
  #################################
  # Lecture & Parsing
  #################################

  # Lit toutes les lignes d’un fichier en supprimant le "\n".
  #
  # @param path [String] chemin du fichier
  # @return [Array<String>] tableau des lignes du fichier
  #
  # @example
  #   # fichier "input.txt" :
  #   #  A
  #   #  B
  #   Utils.read_lines("input.txt")
  #   # => ["A", "B"]
  def self.read_lines(path)
    File.readlines(path, chomp: true)
  end

  # Extrait tous les entiers d'une chaîne de caractères.
  #
  # @param line [String] La chaîne contenant un ou plusieurs entiers.
  # @return [Array<Integer>] Liste des entiers trouvés dans la chaîne (peut être vide).
  #
  # @example
  #   Utils.parse_ints("x=10, y=-5, z=3")
  #   # => [10, -5, 3]
  #
  # @example
  #   Utils.parse_ints("aucun nombre ici")
  #   # => []
  def self.parse_ints(line)
    line.scan(/-?\d+/).map(&:to_i)
  end

  # Lit un fichier et convertit en entiers.
  #
  # @param path [String] chemin du fichier
  # @param sep [String, nil] séparateur (nil = une valeur par ligne)
  # @return [Array<Integer>, Array<Array<Integer>>] tableau d’entiers ou tableau de tableaux
  #
  # @example
  #   # fichier "nums.txt" :
  #   #  1
  #   #  2
  #   Utils.read_numbers("nums.txt")
  #   # => [1, 2]
  #
  #   # fichier "pairs.txt" :
  #   #  1,2
  #   #  3,4
  #   Utils.read_numbers("pairs.txt", ",")
  #   # => [[1, 2], [3, 4]]
  def self.read_numbers(path, sep = nil)
    read_lines(path).map do |line|
      sep ? line.split(sep).map(&:to_i) : line.to_i
    end
  end

  # Lit un fichier avec 2 colonnes séparées par espaces.
  #
  # @param path [String] chemin du fichier
  # @parem sep [String] le délimiteur de colonnes (par défaut à un espace)
  # @return [Array<Array<Integer>>] [colonne_gauche, colonne_droite]
  #
  # @example
  #   # fichier :
  #   #  1 4
  #   #  2 5
  #   Utils.read_two_columns("pairs.txt")
  #   # => [[1, 2], [4, 5]]
  def self.read_two_columns(path, sep = ' ')
    left, right = read_lines(path).map { |line| line.split(sep).map(&:to_i) }.transpose
    [left, right]
  end

  # Lit un fichier avec plusieurs colonnes séparées par espaces.
  #
  # @param path [String] chemin du fichier
  # @parem sep [String] le délimiteur de colonnes (par défaut à un espace)
  # @return [Array<Array<Integer>>] [colonne_1, ..., colonne_n]
  #
  # @example
  #   # fichier :
  #   #  123 328  51 64 
  #   #   45 64  387 23 
  #   #    6 98  215 314
  #   Utils.read_columns("pairs.txt")
  #   # => [[[1, 2, 3], [4, 5], [6]], [[3, 2, 8], [6, 4], [9, 8]], [[5, 1], [3, 8, 7], [2, 1, 5]], [[6, 4], [2, 3], [3, 1, 4]]]
  def self.read_columns(path, sep = ' ')
    read_lines(path).map do |line|
      line.split(sep).map do |word|
        if word.length != 1 || word.chars.all? { |c| c.match?(/\d/) }
          word.to_i
        else
          word
        end
      end
    end.transpose
  end

  # Lit un fichier comme une matrice de caractères.
  #
  # @param path [String] chemin du fichier
  # @return [Array<Array<String>>] matrice de caractères
  #
  # @example
  #   # fichier :
  #   #  ABC
  #   #  DEF
  #   Utils.read_matrix("grid.txt")
  #   # => [["A","B","C"], ["D","E","F"]]
  def self.read_matrix(path)
    read_lines(path).map(&:chars)
  end

  # Lit un fichier comme une matrice d'entiers.
  #
  # @param path [String] chemin du fichier
  # @return [Array<Array<Int>>] matrice d'entiers
  #
  # @example
  #   # fichier :
  #   #  123
  #   #  456
  #   Utils.read_matrix("grid.txt")
  #   # => [[1,2,3], [4,5,6]]
  def self.read_int_matrix(path)
    read_matrix(path).map {|array| array.map(&:to_i)}
  end

  # Transpose une grille (inverse lignes et colonnes)
  # Utile pour transformer des données verticales en horizontales ou vice-versa
  #
  # @param grid [Array<Array<Object>>] grille à transposer
  # @return [Array<Array<Object>>] grille transposée
  #
  # @example
  #   grid = [
  #     ["A", "B", "C"],
  #     ["D", "E", "F"]
  #   ]
  #   Utils.transpose_grid(grid)
  #   # => [["A", "D"], ["B", "E"], ["C", "F"]]
  #
  # @example
  #   # Utile pour lire des colonnes de nombres
  #   numbers = [
  #     [1, 2, 3],
  #     [4, 5, 6]
  #   ]
  #   Utils.transpose_grid(numbers)
  #   # => [[1, 4], [2, 5], [3, 6]]
  def self.transpose_grid(grid)
    grid.transpose
  end

  # Cette fonction retourne la taille de la grille (hauteur, largeur)
  #
  # @param [Array<Array<String>>] matrice de caractères
  # @return [Array<Integer>] un tableau contenant la hauteur (height) et la largeur (width) de la grille
  # 
  # @example
  #   # grid = [["A","B","C"], ["D","E","F"]]
  #   # irb(main):003:0> height, width = Utils.get_size_of_grid(grid)
  #   # => [2, 3]
  #   # irb(main):004:0> height
  #   # => 2
  #   # irb(main):005:0> width
  #   # => 3
  def self.get_size_of_grid(grid)
    [
      grid.size, # height
      grid[0].size # width
    ]
  end

  # Décale circulairement toutes les cases d'une grille dans une direction
  # Ce qui sort d'un côté de la grille réapparaît de l'autre côté
  # Ne modifie pas la grille d'origine : une nouvelle grille est renvoyée
  #
  # @param grid [Array<Array>] la grille (tableau de lignes)
  # @param n [Integer] le nombre de cases de décalage (positif, peut dépasser la taille de la grille)
  # @param direction [Symbol] :right, :left, :up ou :down
  # @return [Array<Array>] la grille décalée
  # @raise [ArgumentError] si la direction n'est pas reconnue
  #
  # @example Décalage vers la droite
  #   grid = [
  #            [1, 2, 3],
  #            [4, 5, 6], 
  #            [7, 8, 9]
  #          ]
  #   Utils.shift_grid(grid, 1, :right)
  #   # => [
  #          [3, 1, 2],
  #          [6, 4, 5],
  #          [9, 7, 8]
  #        ]
  #
  # @example Décalage vers le bas
  #   Utils.shift_grid(grid, 1, :down)
  #   # => [
  #          [7, 8, 9],
  #          [1, 2, 3],
  #          [4, 5, 6]
  #        ]
  def self.shift_grid(grid, n, direction)
    case direction
    when :right then grid.map { |row| row.rotate(-n) }
    when :left then grid.map { |row| row.rotate(n) }
    when :down then grid.map(&:dup).rotate(-n)
    when :up then grid.map(&:dup).rotate(n)
    else raise ArgumentError, "direction inconnue : #{direction.inspect}"
    end
  end

  # Fait tourner les anneaux concentriques d'une grille (le bord, puis la couche intérieure, ...)
  # Chaque case avance de n positions le long de son anneau
  # Ne modifie pas la grille d'origine : une nouvelle grille est renvoyée
  #
  # @param grid [Array<Array>] la grille (tableau de lignes)
  # @param n [Integer] le nombre de positions (positif, peut dépasser le périmètre)
  # @param direction [Symbol] :left (sens inverse des aiguilles d'une montre)
  #   ou :right (sens des aiguilles d'une montre)
  # @param layers [Integer, nil] le nombre de couches à faire tourner en partant
  #   du bord (nil pour toutes)
  # @return [Array<Array>] la grille transformée
  # @raise [ArgumentError] si la direction n'est pas reconnue
  #
  # @example Rotation vers la gauche
  #   grid = [
  #            [1, 2, 3],
  #            [4, 5, 6],
  #            [7, 8, 9]
  #          ]
  #   Utils.rotate_rings(grid, 1, :left)
  #   # => [
  #          [2, 3, 6],
  #          [1, 5, 9],
  #          [4, 7, 8]
  #        ]
  #
  # @example Rotation vers la droite
  #   Utils.rotate_rings(grid, 1, :right)
  #   # => [
  #          [4, 1, 2],
  #          [7, 5, 3],
  #          [8, 9, 6]
  #        ]
  def self.rotate_rings(grid, n, direction = :left, layers: nil)
    raise ArgumentError, "direction inconnue : #{direction.inspect}" unless %i[left right].include?(direction)
    height,width = get_size_of_grid(grid)
    result = grid.map(&:dup)
    max_layers = [height, width].min / 2
    count = layers ? [layers, max_layers].min : max_layers
    count.times do |k|
      top = k
      bottom = height - 1 - k
      left = k
      right = width - 1 - k
      coords = []
      (top...bottom).each { |y| coords << [y, left] }
      (left...right).each { |x| coords << [bottom, x] }
      bottom.downto(top + 1) { |y| coords << [y, right] }
      right.downto(left + 1) { |x| coords << [top, x] }
      values = coords.map { |y, x| grid[y][x] }
      rotated = direction == :left ? values.rotate(-n) : values.rotate(n)
      coords.each_with_index { |(y, x), j| result[y][x] = rotated[j] }
    end
    result
  end

  # Clone en profondeur un objet (copie complète indépendante)
  # Contrairement à .dup ou .clone, modifie la copie sans affecter l'original
  # Fonctionne avec tableaux imbriqués, hash, et objets complexes
  #
  # @param obj [Object] objet à cloner
  # @return [Object] copie profonde de l'objet
  #
  # @example
  #   original = [[1, 2], [3, 4]]
  #   copie = Utils.deep_clone(original)
  #   copie[0][0] = 999
  #   puts original.inspect  # => [[1, 2], [3, 4]] (inchangé)
  #   puts copie.inspect     # => [[999, 2], [3, 4]]
  #
  # @example
  #   # Avec des hash imbriqués
  #   data = { a: { b: [1, 2, 3] } }
  #   copie = Utils.deep_clone(data)
  #   copie[:a][:b] << 4
  #   puts data.inspect   # => {:a=>{:b=>[1, 2, 3]}} (inchangé)
  #   puts copie.inspect  # => {:a=>{:b=>[1, 2, 3, 4]}}
  def self.deep_clone(obj)
    Marshal.load(Marshal.dump(obj))
  end

  # Duplique les lignes spécifiées dans une grille (insère une copie juste en dessous).
  # Utile par exemple pour "expandre" une grille où certaines lignes sont vides.
  #
  # @param grid [Array<Array<Object>>] la grille à modifier
  # @param row_indices [Array<Integer>] indices (0-based) des lignes à dupliquer
  # @return [Array<Array<Object>>] nouvelle grille avec les lignes dupliquées
  #
  # @example
  #   grid = [
  #     ["a", "b"],
  #     [".", "."],
  #     ["c", "d"]
  #   ]
  #   Utils.expand_rows(grid, [1])
  #   # => [["a","b"], [".","."], [".","."],[" c","d"]]
  #
  # @example Plusieurs lignes à dupliquer
  #   Utils.expand_rows(grid, [0, 2])
  #   # => [["a","b"],["a","b"], [".","."], ["c","d"],["c","d"]]
  def self.expand_rows(grid, row_indices)
    result = []
    grid.each_with_index do |row, i|
      result << row
      result << row.dup if row_indices.include?(i)
    end
    result
  end

  # Duplique les colonnes spécifiées dans une grille (insère une copie juste à droite).
  # Utile par exemple pour "expandre" une grille où certaines colonnes sont vides.
  #
  # @param grid [Array<Array<Object>>] la grille à modifier
  # @param col_indices [Array<Integer>] indices (0-based) des colonnes à dupliquer
  # @return [Array<Array<Object>>] nouvelle grille avec les colonnes dupliquées
  #
  # @example
  #   grid = [
  #     ["a", ".", "b"],
  #     ["c", ".", "d"]
  #   ]
  #   Utils.expand_cols(grid, [1])
  #   # => [["a",".",".","b"], ["c",".",".","d"]]
  #
  # @example Plusieurs colonnes à dupliquer
  #   Utils.expand_cols(grid, [0, 2])
  #   # => [["a","a",".","b","b"], ["c","c",".","d","d"]]
  def self.expand_cols(grid, col_indices)
    grid.map do |row|
      new_row = []
      row.each_with_index do |cell, j|
        new_row << cell
        new_row << cell if col_indices.include?(j)
      end
      new_row
    end
  end

  # Itère sur toutes les combinaisons de k indices avec i₀ < i₁ < ... < iₖ₋₁
  #
  # Génère toutes les combinaisons de k indices distincts en ordre croissant
  # dans l'intervalle [start, n). Généralisation de loop_two_levels à k niveaux.
  #
  # @param n [Integer] La limite supérieure exclusive de l'intervalle
  # @param levels [Integer] Le nombre de niveaux d'imbrication (k indices) (défaut: 2)
  # @param start [Integer] La limite inférieure inclusive (défaut: 0)
  # @param step [Integer] La distance minimale entre indices consécutifs (défaut: 1)
  # @yield [*indices] Exécute le block avec un tableau de k indices
  # @yieldparam indices [Array<Integer>] Tableau de k indices en ordre croissant
  # @return [void] Ne retourne rien si un block est fourni
  # @return [Enumerator] Retourne un Enumerator si aucun block n'est fourni
  #
  # @example 2 niveaux (équivalent à loop_two_levels)
  #   Utils.loop_n_levels(5, 2) do |i, j|
  #     puts "#{i}, #{j}"
  #   end
  #   # Affiche: (0,1), (0,2), (0,3), (0,4), (1,2), (1,3), (1,4), (2,3), (2,4), (3,4)
  #
  # @example 3 niveaux (triplets)
  #   Utils.loop_n_levels(5, 3) do |i, j, k|
  #     puts "#{i}, #{j}, #{k}"
  #   end
  #   # Affiche: (0,1,2), (0,1,3), (0,1,4), (0,2,3), (0,2,4), (0,3,4),
  #   #          (1,2,3), (1,2,4), (1,3,4), (2,3,4)
  #
  # @example 4 niveaux avec step = 2
  #   Utils.loop_n_levels(10, 4, step: 2) do |i, j, k, l|
  #     puts "#{i}, #{j}, #{k}, #{l}"
  #   end
  #   # Génère des quadruplets avec distance >= 2 entre chaque indice
  #
  # @example Calcul de distance entre triplets de points
  #   boxes = [[0,0,0], [1,1,1], [2,2,2], [3,3,3], [4,4,4]]
  #   Utils.loop_n_levels(boxes.length, 3) do |i, j, k|
  #     # Calcul sur les 3 points boxes[i], boxes[j], boxes[k]
  #     area = calculate_triangle_area(boxes[i], boxes[j], boxes[k])
  #     puts "Triangle #{i}-#{j}-#{k}: aire = #{area}"
  #   end
  #
  # @example Utilisation sans block
  #   triplets = Utils.loop_n_levels(5, 3).to_a
  #   # => [[0,1,2], [0,1,3], [0,1,4], [0,2,3], [0,2,4], [0,3,4],
  #   #     [1,2,3], [1,2,4], [1,3,4], [2,3,4]]
  #
  # @example 1 niveau (cas dégénéré, simple boucle)
  #   Utils.loop_n_levels(5, 1) do |i|
  #     puts i
  #   end
  #   # Affiche: 0, 1, 2, 3, 4
  #
  # @note Génère C(n,k) = n!/(k!(n-k)!) combinaisons pour step=1
  # @note La complexité augmente exponentiellement avec levels
  # @raise [ArgumentError] si levels < 1
  # @raise [ArgumentError] si step < 1
  # @raise [ArgumentError] si n < start + (levels-1)*step (impossible)
  def self.loop_n_levels(n, levels: 2, start: 0, step: 1)
    raise ArgumentError, "Au moins 1 niveau est requis !" if levels < 1
    raise ArgumentError, "step >= 1 !!!" if step < 1
    raise ArgumentError, "start < n !!!" if start >= n
    min_n = start + (levels - 1) * step
    raise ArgumentError, "n must be at least #{min_n} for #{levels} levels with step #{step}" if n <= min_n
    return enum_for(:loop_n_levels, n, levels: levels, start: start, step: step) unless block_given?

    buffer = Array.new(levels)
    generate_combinations_fast(n, levels, start, step, buffer, 0) do |indices|
      yield(*indices)
    end
  end
  
  # Génère récursivement les combinaisons
  # @param n [Integer] Limite supérieure
  # @param remaining [Integer] Nombre de niveaux restants
  # @param current_start [Integer] Début pour le niveau actuel
  # @param step [Integer] Distance minimale
  # @param buffer [Array<Integer>] Indices accumulés
  # @param depth [Integer] La profondeur à laquelle on doit itérer (basiquement 0)
  # @yield [Array<Integer>] Combinaison complète
  def self.generate_combinations_fast(n, remaining, current_start, step, buffer, depth, &block)
    if remaining == 0
      yield buffer
      return
    end
    max_i = n - (remaining - 1) * step
    i = current_start
    while i < max_i
      buffer[depth] = i
      generate_combinations_fast(n, remaining - 1, i + step, step, buffer, depth + 1, &block)
      i += 1
    end
  end

  # Lit un CSV simple.
  #
  # @param path [String] chemin du fichier
  # @param sep [String] séparateur (par défaut ",")
  # @return [Array<Array<String>>] tableau de lignes
  #
  # @example
  #   # fichier :
  #   #  a,b,c
  #   #  d,e,f
  #   Utils.read_csv("data.csv")
  #   # => [["a","b","c"], ["d","e","f"]]
  def self.read_csv(path, sep = ",")
    read_lines(path).map { |line| line.split(sep) }
  end

  # Découpe un fichier en blocs de lignes séparées par des lignes vides.
  #
  # @param path [String] chemin du fichier
  # @return [Array<Array<String>>] tableau de blocs
  #
  # @example
  #   # fichier :
  #   #  A
  #   #
  #   #  B
  #   #  C
  #   Utils.read_blocks("blocks.txt")
  #   # => [["A"], ["B", "C"]]
  def self.read_blocks(path)
    read_lines(path).slice_before("").map { |block| block.reject(&:empty?) }.to_a
  end

  #################################
  # Tableaux
  #################################

  # Échange les valeurs de deux variables ou éléments et les retourne sous forme de tableau.
  #
  # @param a [Object] la première valeur
  # @param b [Object] la seconde valeur
  # @return [Array(Object, Object)] un tableau contenant les deux valeurs inversées [b, a]
  #
  # @example Échange de deux variables indépendantes
  #   x = "gauche"
  #   y = "droite"
  #   x, y = Utils.swap(x, y)
  #   # x => "droite"
  #   # y => "gauche"
  #
  # @example Utilisation directe du tableau retourné
  #   Utils.swap(1, 2)
  #   # => [2, 1]
  def self.swap(a, b)
    [b, a]
  end


  # Transforme un fichier clé: valeur en hash.
  #
  # @param path [String] chemin du fichier
  # @param sep [String] séparateur (par défaut ":")
  # @return [Hash{String => String}]
  #
  # @example
  #   # fichier :
  #   #  a:1
  #   #  b:2
  #   Utils.read_key_values("map.txt")
  #   # => {"a"=>"1", "b"=>"2"}
  def self.read_key_values(path, sep = ":")
    read_lines(path).map { |line| line.split(sep, 2) }.to_h
  end

  # Lit une liste d’entiers séparés par sep sur une seule ligne.
  #
  # @param path [String]
  # @param sep [String] séparateur (par défaut ",")
  # @return [Array<Integer>]
  #
  # @example
  #   # fichier :
  #   #  1,2,3
  #   Utils.read_int_list("list.txt")
  #   # => [1,2,3]
  def self.read_int_list(path, sep = ",")
    read_lines(path).first.split(sep).map(&:to_i)
  end

  # Somme d’un tableau.
  #
  # @param array [Array<Numeric>]
  # @return [Numeric]
  #
  # @example
  #   Utils.sum([1,2,3])
  #   # => 6
  def self.sum(array)
    array.reduce(0, :+)
  end

  # Produit d’un tableau.
  #
  # @param array [Array<Numeric>]
  # @return [Numeric]
  #
  # @example
  #   Utils.product([2,3,4])
  #   # => 24
  def self.product(array)
    array.reduce(1, :*)
  end

  # Compte les occurrences de chaque élément.
  #
  # @param array [Array]
  # @return [Hash{Object => Integer}]
  #
  # @example
  #   Utils.count_occurrences(["a","b","a"])
  #   # => {"a"=>2,"b"=>1}
  def self.count_occurrences(array)
    array.tally
  end

  # Fonction inverse de tally
  #
  # @param [Hash{Object => Integer}]
  # @return array [Array]
  #
  # @example
  #   Utils.untally({"A"=>4, "B" => 2, "I"=>1, "J" => 1})
  #   # => ["A", "A", "A", "A", "B", "B", "I", "J"]
  def self.untally(hash)
    hash.flat_map { |index, count| [index] * count }
  end

  # Nombre d’éléments distincts.
  #
  # @param array [Array]
  # @return [Integer]
  #
  # @example
  #   Utils.uniq_count([1,2,2,3])
  #   # => 3
  def self.uniq_count(array)
    array.uniq.size
  end

  # Découpe un tableau en sous-tableaux de taille fixe.
  #
  # @param array [Array]
  # @param size [Integer]
  # @return [Array<Array>]
  #
  # @example
  #   Utils.chunks([1,2,3,4,5], 2)
  #   # => [[1,2],[3,4],[5]]
  def self.chunks(array, size)
    array.each_slice(size).to_a
  end

  # Fenêtre glissante.
  #
  # @param array [Array]
  # @param size [Integer]
  # @return [Array<Array>]
  #
  # @example
  #   Utils.sliding_window([1,2,3,4], 3)
  #   # => [[1,2,3],[2,3,4]]
  def self.sliding_window(array, size)
    array.each_cons(size).to_a
  end

  # Permutations du tableau.
  #
  # @param array [Array]
  # @return [Array<Array>]
  #
  # @example
  #   Utils.permutations([1,2])
  #   # => [[1,2],[2,1]]
  def self.permutations(array)
    array.permutation.to_a
  end

  # Combinaisons de `size` éléments.
  #
  # @param array [Array]
  # @param size [Integer]
  # @return [Array<Array>]
  #
  # @example
  #   Utils.combinations([1,2,3], 2)
  #   # => [[1,2],[1,3],[2,3]]
  def self.combinations(array, size)
    array.combination(size).to_a
  end

  #################################
  # Mathématiques
  #################################

  # Lecture de coordonnées x,y.
  #
  # @param path [String]
  # @param sep [String]
  # @return [Array<Array<Integer>>]
  #
  # @example
  #   # fichier :
  #   #  1,2
  #   #  3,4
  #   Utils.read_coordinates("coords.txt")
  #   # => [[1,2],[3,4]]
  def self.read_coordinates(path, sep = ",")
    read_lines(path).map { |line| line.split(sep).map(&:to_i) }
  end

  # PGCD.
  #
  # @param a [Integer]
  # @param b [Integer]
  # @return [Integer]
  #
  # @example
  #   Utils.gcd(48,18)
  #   # => 6
  def self.gcd(a, b)
    b == 0 ? a : gcd(b, a % b)
  end

  # PPCM.
  #
  # @param a [Integer]
  # @param b [Integer]
  # @return [Integer]
  #
  # @example
  #   Utils.lcm(6,8)
  #   # => 24
  def self.lcm(a, b)
    return 0 if a == 0 || b == 0
    (a * b) / gcd(a, b)
  end

  # Distance de Manhattan.
  #
  # @param p1 [Array<Integer>] [x,y]
  # @param p2 [Array<Integer>] [x,y]
  # @return [Integer]
  #
  # @example
  #   Utils.manhattan([1,2],[4,6])
  #   # => 7
  def self.manhattan(p1, p2)
    (p1[0] - p2[0]).abs + (p1[1] - p2[1]).abs
  end

  # Distance euclidienne.
  #
  # @param p1 [Array<Integer>]
  # @param p2 [Array<Integer>]
  # @return [Float]
  #
  # @example
  #   Utils.euclidean([0,0],[3,4])
  #   # => 5.0
  def self.euclidean(p1, p2)
    Math.sqrt((p1[0] - p2[0])**2 + (p1[1] - p2[1])**2)
  end

  #################################
  # Chaînes
  #################################

  # Chiffres d’une chaîne.
  #
  # @param string [String]
  # @return [Array<Integer>]
  #
  # @example
  #   Utils.digits("123")
  #   # => [1,2,3]
  def self.digits(string)
    string.chars.map(&:to_i)
  end

  # Compte les occurrences de caractères.
  #
  # @param string [String]
  # @return [Hash{String => Integer}]
  #
  # @example
  #   Utils.char_count("hello")
  #   # => {"h"=>1,"e"=>1,"l"=>2,"o"=>1}
  def self.char_count(string)
    string.chars.tally
  end

  # Rotation circulaire d’une chaîne.
  #
  # @param string [String]
  # @param n [Integer] décalage
  # @return [String]
  #
  # @example
  #   Utils.rotate("abc", 1)
  #   # => "bca"
  def self.rotate(string, n)
    n %= string.size
    string.chars.rotate(n).join
  end

  # Détermine si une string passée en paramètre est un caractère
  #
  # @param lookAhead [String]
  # @return [Boolean]
  # @example
  #   Utils.letter?('a') => true
  #   Utils.letter?('1') => false 
  def self.letter?(lookAhead)
    lookAhead.match?(/[[:alpha:]]/)
  end

  # Détermine la position dans l'alphabet d'un caractère
  #
  # @param lookAhead [String]
  # @return [Integer] la position correspondante
  # @return nil si le paramètre n'est pas une lettre
  # @example
  #   Utils.get_position_in_alphabet?('a') => 1
  #   Utils.get_position_in_alphabet?('z') => 26
  #   Utils.get_position_in_alphabet?('m') => 13
  #   Utils.get_position_in_alphabet?('M') => 13
  #   Utils.get_position_in_alphabet?('1') => nil
  def self.get_position_in_alphabet(char)
    return nil unless letter?(char)
    char.downcase.ord - 97 + 1
  end

  #################################
  # Grilles & Coordonnées
  #################################

  # Voisins 4 directions.
  #
  # @param x [Integer]
  # @param y [Integer]
  # @return [Array<Array<Integer>>]
  #
  # @example
  #   Utils.neighbors4(1,1)
  #   # => [[0,1],[2,1],[1,0],[1,2]]
  def self.neighbors4(x, y)
    [[x-1, y], [x+1, y], [x, y-1], [x, y+1]]
  end

  # Voisins 8 directions.
  #
  # @param x [Integer]
  # @param y [Integer]
  # @return [Array<Array<Integer>>]
  #
  # @example
  #   Utils.neighbors8(0,0)
  #   # => [[-1,-1],[-1,0],[-1,1],[0,-1],[0,1],[1,-1],[1,0],[1,1]]
  def self.neighbors8(x, y)
    (-1..1).flat_map do |dx|
      (-1..1).map { |dy| [x + dx, y + dy] }
    end.reject { |nx, ny| nx == x && ny == y }
  end

  # Vérifie si une coordonnée est dans les bornes.
  #
  # @param x [Integer]
  # @param y [Integer]
  # @param width [Integer]
  # @param height [Integer]
  # @return [Boolean]
  #
  # @example
  #   Utils.in_bounds?(2,3,5,5)
  #   # => true
  def self.in_bounds?(x, y, width, height)
    x >= 0 && y >= 0 && x < width && y < height
  end

  # Parcourt les voisins d'une case (i, j) dans une grille et yield chaque voisin valide.
  # Utilise neighbors4 (4 directions) ou neighbors8 (8 directions + diagonales).
  #
  # @param grid   [Array<Array<Object>>] la grille
  # @param i      [Integer] ligne courante
  # @param j      [Integer] colonne courante
  # @param diagonal [Boolean] autorise les diagonales (défaut: false)
  # @yield [ni, nj, cell] coordonnées et valeur de chaque voisin valide
  # @yieldparam ni   [Integer] ligne du voisin
  # @yieldparam nj   [Integer] colonne du voisin
  # @yieldparam cell [Object]  valeur dans la grille à (ni, nj)
  # @return [Enumerator] si aucun bloc fourni
  #
  # @example Sans diagonale
  #   Utils.each_neighbor(grid, 1, 1) { |ni, nj, cell| puts "#{ni},#{nj} => #{cell}" }
  #
  # @example Avec diagonale
  #   Utils.each_neighbor(grid, 1, 1, diagonal: true) { |ni, nj, cell| ... }
  #
  # @example Sans bloc (enumerator)
  #   Utils.each_neighbor(grid, 0, 0).map { |ni, nj, _| [ni, nj] }
  def self.each_neighbor(grid, i, j, diagonal: false)
    return enum_for(:each_neighbor, grid, i, j, diagonal: diagonal) unless block_given?
    height, width = get_size_of_grid(grid)
    deltas = diagonal ? neighbors8(0, 0) : neighbors4(0, 0)
    deltas.each do |di, dj|
      ni, nj = i + di, j + dj
      next unless in_bounds?(ni, nj, height, width)
      yield ni, nj, grid[ni][nj]
    end
  end

  # Affiche joliment une grille.
  #
  # @param grid [Array<Array<String>>]
  # @return [void]
  #
  # @example
  #   Utils.print_grid([["A","B"],["C","D"]])
  #   # affiche :
  #   # AB
  #   # CD
  def self.print_grid(grid)
    grid.each { |row| puts row.join }
  end

  # Recherche la première occurrence d'une valeur dans une grille 2D.
  #
  # @param value [Object] La valeur à rechercher dans la grille.
  # @param grid [Array<Array<Object>>] La grille 2D dans laquelle effectuer la recherche.
  # @return [Array<Integer>, nil] Les coordonnées `[x, y]` de la première occurrence trouvée, ou `nil` si la valeur n'est pas présente.
  #
  # @example
  #   grid = [
  #     [1, 2, 3],
  #     [4, 5, 6],
  #     [7, 8, 9]
  #   ]
  #   Utils.find_in_grid(5, grid)
  #   # => [1, 1]
  #
  #   Utils.find_in_grid(10, grid)
  #   # => nil
  def self.find_in_grid(value, grid)
    grid.each_with_index do |row, y|
      x = row.index(value)
      return [y, x] if x
    end
    nil
  end

  # Recherche toutes les occurrences d'une valeur dans une grille 2D.
  #
  # @param value [Object] La valeur à rechercher dans la grille.
  # @param grid [Array<Array<Object>>] La grille 2D dans laquelle effectuer la recherche.
  # @return [Array<Array<Integer>>, nil] Les coordonnées `[x, y]` des occurrences trouvées, ou `nil` si la valeur n'est pas présente.
  #
  # @example
  #   grid = [
  #     [1, 2, 3],
  #     [4, 5, 6],
  #     [7, 8, 5]
  #   ]
  #   Utils.find_all_in_grid(5, grid)
  #   # => [[1, 1], [2, 2]]
  #
  #   Utils.find_all_in_grid(10, grid)
  #   # => nil
  def self.find_all_in_grid(value, grid)
    grid.each_with_index.flat_map do |row, y|
      row.each_index.select { |x| row[x] == value }.map { |x| [y, x] }
    end
  end

  # Recherche un nombre à partir de coordonnées x y dans un grille (grid)
  #
  # @param grid [Array<Array<Object>>] La grille 2D dans laquelle effectuer la recherche
  # @param [Integer] x abscisse
  # @param [Integer] y l'ordonnée
  # @return [Integer] le nombre trouvée
  # @example
  #   grid = [
  #     [1, 2, 3],
  #     [4, 5, 6],
  #     [7, 8, 9]
  #   ]
  #   Utils.extract_number_from_coordinate_in_grid(grid, 1, 1)
  #   # => 456
  def self.extract_number_from_coordinate_in_grid(grid, x, y)
    width = grid[0].size
    start = x
    while start > 0 && is_digit?(grid[y][start - 1])
      start -= 1
    end
    number = ""
    i = start
    while i < width && is_digit?(grid[y][i])
      number << grid[y][i]
      i += 1
    end
    number.to_i
  end


  #################################
  # Divers
  #################################

  # Convertit une chaîne binaire en entier.
  #
  # @param string [String]
  # @return [Integer]
  #
  # @example
  #   Utils.binary_to_int("1011")
  #   # => 11
  def self.binary_to_int(string)
    string.to_i(2)
  end

  # Si c'est un chiffre ou non
  #
  # @param [String] le caractère à tester
  # @return [True] si ça l'est
  # @return [False] sinon
  #
  # @example
  #   Utils.is_single_digit("3")
  #   # => true
  #   Utils.is_single_digit("33")
  #   # => false
  def self.is_single_digit?(ch)
    ch.match?(/\A-?\d{1}\z/)
  end

  # Détermine si un caractère passé est un nombre/chiffre.
  #
  # @param char [String] la chaîne à essayer
  # @return [Boolean] true si nombre, false sinon
  #
  # @example
  # Utils.is_digit?('1') => true
  # Utils.is_digit?('-1') => true
  # Utils.is_digit?('z') => false
  # Utils.is_digit?('-1') => true
  # Utils.is_digit?('1z') => false
  def self.is_digit?(char)
    return char.finite? if char.is_a?(Float)
    return true if char.is_a?(Integer)
    return false unless char.is_a?(String)
    char.strip.match?(/\A[+-]?\d+\z/)
  end

  # Convertit un entier en binaire (avec padding optionnel).
  #
  # @param n [Integer]
  # @param size [Integer, nil]
  # @return [String]
  #
  # @example
  #   Utils.int_to_binary(5)
  #   # => "101"
  #
  #   Utils.int_to_binary(5, 4)
  #   # => "0101"
  def self.int_to_binary(n, size = nil)
    bin = n.to_s(2)
    size ? bin.rjust(size, "0") : bin
  end

  # Retourne un Hash des valeurs hexadecimales en binaires.
  #
  # return [Hash]
  def self.get_hexa_to_binary_hash = {0 => '0000',1 => '0001',2 => '0010',3 => '0011',4 => '0100',5 => '0101',6 => '0110',7 => '0111',8 => '1000',9 => '1001','A' => '1010','B' => '1011','C' => '1100','D' => '1101','E' => '1110','F' => '1111'}

  # Helper debug.
  #
  # @param var [Object]
  # @param label [String, nil]
  # @return [void]
  #
  # @example
  #   Utils.debug([1,2,3], "Array")
  #   # => "Array: [1, 2, 3]"
  def self.debug(var, label = "DEBUG")
    my_puts(:cyan, "#{label} : #{var.inspect}")
  end

  # Flood fill sur une grille 2D.
  #
  # @param grid [Array<Array<String>>]
  # @param start [Array<Integer>] coordonnée [x,y]
  # @param passable [Proc] condition de passage
  # @return [Array<Array<Integer>>] coordonnées visitées
  #
  # @example
  #   grid = [
  #     [".",".","#"],
  #     [".","#","."],
  #     [".",".","."]
  #   ]
  #   Utils.flood_fill(grid, [0,0])
  #   # => [[0,0],[1,0],[0,1],[0,2],[1,2],[2,2]]
  def self.flood_fill(grid, start, passable: ->(cell) { cell != "#" })
    visited = Set.new
    to_visit = [start]
    height, width = get_size_of_grid(grid)
    until to_visit.empty?
      x, y = to_visit.pop
      next unless in_bounds?(x, y, width, height)
      next if visited.include?([x, y])
      next unless passable.call(grid[y][x])
      visited << [x, y]
      neighbors4(x, y).each do |nx, ny|
        to_visit << [nx, ny] unless visited.include?([nx, ny])
      end
    end
    visited
  end

  # Mesure le temps d’exécution d’un bloc.
  #
  # @param label [String]
  # @yield bloc de code à mesurer
  # @return [Object] résultat du bloc
  #
  # @example
  #   Utils.time("Computation") { (1..1_000_000).sum }
  #   # affiche "Computation: X.XXX sec"
  def self.time(label = "Execution")
    start = Time.now
    result = yield
    puts "#{COLOR[:yellow]}#{label}: #{COLOR[:green]}#{Time.now - start} secondes#{COLOR[:nc]}"
    result
  end


  #################################
  # Graphes
  #################################

  # Crée un graphe vide avec auto-initialisation.
  # Un graphe est représenté par un Hash où chaque clé (nœud) pointe vers un Set de nœuds voisins.
  # Les nœuds peuvent être n'importe quel objet hashable : Integer, String, Array [x,y], etc.
  #
  # @return [Hash{Object => Set<Object>}] graphe vide
  #
  # @example
  #   graph = Utils.empty_graph
  #   graph[1] << 2
  #   graph[1] << 3
  #   graph[2] << 4
  #   # => {1=>#<Set: {2, 3}>, 2=>#<Set: {4}>}
  def self.empty_graph
    Hash.new { |h, k| h[k] = Set.new }
  end

  # Crée un graphe pondéré vide.
  # Chaque nœud pointe vers un Hash {voisin => poids}.
  # Utilisé pour Dijkstra et algorithmes avec distances/coûts.
  #
  # @return [Hash{Object => Hash{Object => Numeric}}] graphe pondéré vide
  #
  # @example
  #   graph = Utils.empty_weighted_graph
  #   graph["A"]["B"] = 5
  #   graph["A"]["C"] = 3
  #   graph["B"]["D"] = 2
  #   # => {"A"=>{"B"=>5, "C"=>3}, "B"=>{"D"=>2}}
  def self.empty_weighted_graph
    Hash.new { |h, k| h[k] = {} }
  end

  # Convertit une grille 2D en graphe.
  # Chaque cellule passable devient un nœud [x,y] connecté à ses 4 voisins passables.
  # Par défaut, "#" représente un mur (non passable).
  #
  # @param grid [Array<Array<String>>] grille 2D
  # @param passable [Proc] condition pour qu'une cellule soit passable
  # @return [Hash{Array<Integer> => Set<Array<Integer>>}] graphe
  #
  # @example
  #   grid = [
  #     [".", ".", "#"],
  #     [".", "#", "."],
  #     [".", ".", "."]
  #   ]
  #   graph = Utils.grid_to_graph(grid)
  #   # => {[0,0]=>#<Set: {[1,0], [0,1]}>, [1,0]=>#<Set: {[0,0]}>, ...}
  #
  #   # Avec condition personnalisée
  #   graph = Utils.grid_to_graph(grid, passable: ->(cell) { cell != "X" })
  def self.grid_to_graph(grid, passable: ->(cell) { cell != "#" })
    graph = empty_graph
    height = grid.size
    width = grid[0].size
    
    grid.each_with_index do |row, y|
      row.each_with_index do |cell, x|
        next unless passable.call(cell)
        
        neighbors4(x, y).each do |nx, ny|
          next unless in_bounds?(nx, ny, width, height)
          next unless passable.call(grid[ny][nx])
          
          graph[[x, y]] << [nx, ny]
        end
      end
    end
    
    graph
  end

  # Convertit une matrice (numérique ou de caractères) en graphe, pondéré ou non.
  # Contrairement à grid_to_graph, la notion de "mur" passe par passable (pas
  # figée sur "#"), et on peut en plus forcer des arêtes à sens unique via
  # directions (utile pour des pentes/slopes qui n'autorisent qu'une sortie).
  #
  # @param matrix [Array<Array<Object>>] la matrice
  # @param diagonal [Boolean] autorise les diagonales si directions n'est pas fourni (défaut: false)
  # @param passable [Proc] condition cell -> Boolean pour qu'une case soit un nœud (défaut: toujours vrai)
  # @param directions [Proc, nil] fonction cell -> liste de deltas [dx,dy] autorisés en sortie
  #   de cette case. Si nil, utilise neighbors4/neighbors8 (donc arêtes dans les 2 sens).
  #   Sert typiquement à modéliser des pentes à sens unique (ex: "v" => [[0,1]]).
  # @param weight [Proc, nil] fonction cell -> poids numérique. Si nil, le graphe
  #   est non pondéré (Set de voisins). Si fourni, le poids d'une arête est le
  #   poids de la cellule d'arrivée (comme pour une grille de risque).
  # @return [Hash] graphe non pondéré {[x,y] => Set<[x,y]>}, ou pondéré
  #   {[x,y] => Hash{[x,y] => Numeric}} si weight est fourni
  #
  # @example Graphe non pondéré (juste la structure, pour un BFS)
  #   matrix = [
  #     [1, 2],
  #     [3, 4]
  #   ]
  #   Utils.matrix_to_graph(matrix)
  #   # => {[0,0]=>#<Set: {[1,0],[0,1]}>, [1,0]=>#<Set: {[0,0],[1,1]}>, ...}
  #
  # @example Graphe pondéré (poids d'une arête = valeur de la case d'arrivée)
  #   matrix = [
  #     [1, 9],
  #     [1, 1]
  #   ]
  #   graph = Utils.matrix_to_graph(matrix, weight: ->(cell) { cell })
  #   Utils.dijkstra(graph, [0, 0], [1, 1])
  #   # => 3 (chemin : [0,0] -> [0,1] -> [1,1], coûts 1 + 1)
  #
  # @example Murs + pentes à sens unique (type AoC 2023 jour 23)
  #   slope = {
  #     ">" => [[1, 0]],
  #     "<" => [[-1, 0]],
  #     "v" => [[0, 1]],
  #     "^" => [[0, -1]]
  #   }
  #   graph = Utils.matrix_to_graph(
  #     matrix,
  #     passable: ->(cell) { cell != "#" },
  #     directions: ->(cell) { slope[cell] || Utils.neighbors4(0, 0) }
  #   )
  def self.matrix_to_graph(matrix, diagonal: false, passable: ->(cell) { true }, directions: nil, weight: nil)
    graph = weight ? empty_weighted_graph : empty_graph
    height, width = get_size_of_grid(matrix)
    matrix.each_with_index do |row, y|
      row.each_with_index do |cell, x|
        next unless passable.call(cell)
        deltas = directions ? directions.call(cell) : (diagonal ? neighbors8(0, 0) : neighbors4(0, 0))
        deltas.each do |dx, dy|
          nx, ny = x + dx, y + dy
          next unless in_bounds?(nx, ny, width, height)
          ncell = matrix[ny][nx]
          next unless passable.call(ncell)
          if weight
            graph[[x, y]][[nx, ny]] = weight.call(ncell)
          else
            graph[[x, y]] << [nx, ny]
          end
        end
      end
    end
    graph
  end

  # Parse une liste d'arêtes depuis un fichier.
  # Format attendu : "nœud1-nœud2" ou avec séparateur personnalisé.
  # Crée un graphe non-dirigé par défaut (arête bidirectionnelle).
  #
  # @param path [String] chemin du fichier
  # @param sep [String] séparateur entre nœuds
  # @param directed [Boolean] graphe dirigé ou non
  # @return [Hash{String => Set<String>}] graphe
  #
  # @example
  #   # fichier "edges.txt" :
  #   #  A-B
  #   #  B-C
  #   #  C-D
  #   graph = Utils.read_graph("edges.txt")
  #   # => {"A"=>#<Set: {"B"}>, "B"=>#<Set: {"A", "C"}>, "C"=>#<Set: {"B", "D"}>, "D"=>#<Set: {"C"}>}
  #
  #   # Graphe dirigé
  #   graph = Utils.read_graph("edges.txt", directed: true)
  #   # => {"A"=>#<Set: {"B"}>, "B"=>#<Set: {"C"}>, "C"=>#<Set: {"D"}>}
  def self.read_graph(path, sep: "-", directed: false)
    graph = empty_graph
    
    read_lines(path).each do |line|
      from, to = line.split(sep)
      graph[from] << to
      graph[to] << from unless directed
    end
    
    graph
  end

  # Dijkstra : trouve le plus court chemin dans un graphe pondéré ou non pondéré.
  # Retourne la distance minimale entre start et goal.
  #
  # @param graph [Hash{Object => Hash{Object => Numeric}}] graphe pondéré,
  #   ou [Hash{Object => Array<Object>}] graphe non pondéré (poids = 1)
  # @param start [Object] nœud de départ
  # @param goal [Object] nœud d'arrivée
  # @return [Numeric, nil] distance minimale ou nil si inaccessible
  #
  # @example
  #   graph = Utils.empty_weighted_graph
  #   graph["A"]["B"] = 4
  #   graph["A"]["C"] = 2
  #   graph["C"]["B"] = 1
  #   graph["B"]["D"] = 5
  #   graph["C"]["D"] = 8
  #   Utils.dijkstra(graph, "A", "D")
  #   # => 8 (chemin: A -> C -> B -> D = 2 + 1 + 5)
  def self.dijkstra(graph, start, goal)
    distances = Hash.new(Float::INFINITY)
    distances[start] = 0
    visited = Set.new

    queue = PQueue.new { |a, b| a[0] < b[0] } # [distance, node]
    queue.push([0, start])

    until queue.empty?
      dist, node = queue.pop
      next if visited.include?(node)
      visited << node

      return dist if node == goal

      neighbors = graph[node]
      next unless neighbors

      # Supporte les deux formats :
      # - pondéré : { node => { neighbor => weight } }
      # - non pondéré : { node => [neighbor_1, neighbor_2, ..., neighbor_n] }
      if neighbors.is_a?(Hash)
        neighbors.each do |neighbor, weight|
          new_dist = dist + weight
          if new_dist < distances[neighbor]
            distances[neighbor] = new_dist
            queue.push([new_dist, neighbor])
          end
        end
      else
        neighbors.each do |neighbor|
          new_dist = dist + 1
          if new_dist < distances[neighbor]
            distances[neighbor] = new_dist
            queue.push([new_dist, neighbor])
          end
        end
      end
    end

    nil
  end

  # Dijkstra avec reconstruction du chemin.
  # Retourne [distance, chemin] où chemin est un tableau de nœuds.
  #
  # @param graph [Hash{Object => Hash{Object => Numeric}}] graphe pondéré
  # @param start [Object] nœud de départ
  # @param goal [Object] nœud d'arrivée
  # @return [Array(Numeric, Array<Object>), nil] [distance, chemin] ou nil
  #
  # @example
  #   graph = Utils.empty_weighted_graph
  #   graph["A"]["B"] = 4
  #   graph["A"]["C"] = 2
  #   graph["C"]["B"] = 1
  #   graph["B"]["D"] = 5
  #   Utils.dijkstra_path(graph, "A", "D")
  #   # => [8, ["A", "C", "B", "D"]]
  def self.dijkstra_path(graph, start, goal)
    distances = Hash.new(Float::INFINITY)
    distances[start] = 0
    previous = {}
    queue = PQueue.new { |a, b| a[0] < b[0] }
    queue.push([0, start])
    until queue.empty?
      dist, node = queue.pop
      next if dist > distances[node]
      if node == goal
        path = []
        current = goal
        while current
          path.unshift(current)
          current = previous[current]
        end
        return [dist, path]
      end
      graph[node].each do |neighbor, weight|
        new_dist = dist + weight
        if new_dist < distances[neighbor]
          distances[neighbor] = new_dist
          previous[neighbor] = node
          queue.push([new_dist, neighbor])
        end
      end
    end
    nil
  end


  # Dijkstra complet : calcule la distance minimale depuis start vers TOUS les
  # noeuds atteignables du graphe (contrairement a dijkstra qui s'arrete des
  # qu'il atteint goal). Utile quand on doit ensuite croiser ces distances avec
  # celles d'un dijkstra lance depuis l'autre bout (ex: retrouver toutes les
  # cases appartenant a un chemin optimal, pas juste un chemin parmi d'autres).
  #
  # @param graph [Hash{Object => Hash{Object => Numeric}}] graphe pondere
  # @param start [Object] noeud de depart
  # @return [Hash{Object => Numeric}] distance minimale depuis start pour
  #   chaque noeud atteint (les noeuds non atteints valent Float::INFINITY)
  #
  # @example
  #   graph = Utils.empty_weighted_graph
  #   graph["A"]["B"] = 4
  #   graph["A"]["C"] = 2
  #   graph["C"]["B"] = 1
  #   graph["B"]["D"] = 5
  #   Utils.full_dijkstra(graph, "A")
  #   # => {"A"=>0, "B"=>3, "C"=>2, "D"=>8}
  def self.full_dijkstra(graph, start)
    distances = Hash.new(Float::INFINITY)
    distances[start] = 0
    visited = Set.new
    queue = PQueue.new { |a, b| a[0] < b[0] }
    queue.push([0, start])

    until queue.empty?
      dist, node = queue.pop
      next if visited.include?(node)
      visited << node
      graph[node].each do |neighbor, weight|
        new_dist = dist + weight
        if new_dist < distances[neighbor]
          distances[neighbor] = new_dist
          queue.push([new_dist, neighbor])
        end
      end
    end
    distances
  end

  # Tous les chemins les plus courts : explore le graphe en profondeur depuis
  # start jusqu'a target, en coupant dès qu'un chemin dépasse la meilleure
  # longueur trouvée jusque-là. Contrairement à un simple parcours qui s'arrête
  # au premier chemin trouve, celle-ci garde TOUS les chemins de longueur
  # minimale, pas juste un seul (utile quand plusieurs chemins minimaux existent
  # mais n'auront pas le même coût une fois traduits à un niveau superieur).
  #
  # @param graph [Hash{Object => Enumerable<Object>}] graphe non pondéré, chaque
  #   noeud associé à la liste de ses voisins directs
  # @param start [Object] noeud de départ
  # @param target [Object] noeud d'arrivée
  # @return [Array<Array<Object>>] liste de chemins, chaque chemin étant la
  #   liste ordonnée des noeuds traversés de start à target inclus. Tableau vide
  #   si target n'est pas atteignable
  #
  # @example
  #   graph = {"A" => Set["B", "C"], "B" => Set["D"], "C" => Set["D"], "D" => Set[]}
  #   Utils.all_shortest_paths(graph, "A", "D")
  #   # => [["A", "B", "D"], ["A", "C", "D"]]
  def self.all_shortest_paths(graph, start, target)
    best = nil
    results = []

    explore = lambda do |node, path, visited|
      return if best && path.size > best
      if node == target
        if best.nil? || path.size < best
          best = path.size
          results.clear
        end
        results << path.dup if path.size == best
        return
      end
      graph[node].each do |neighbor|
        next if visited.include?(neighbor)
        visited << neighbor
        path << neighbor
        explore.call(neighbor, path, visited)
        path.pop
        visited.delete(neighbor)
      end
    end
    
    explore.call(start, [start], Set.new([start]))
    results
  end

  # Construit un graphe non pondéré à partir d'une grille 2D, en reliant chaque
  # case à ses voisins directs (haut, bas, gauche, droite), et en ignorant les
  # cases vides (les trous du clavier, genre le coin en bas à gauche du numpad).
  # Le graphe résultant associe chaque symbole à l'ensemble des symboles
  # atteignables en un seul déplacement depuis lui.
  #
  # Attention : si un même symbole apparaît plusieurs fois dans la grille, ses
  # occurrences fusionnent dans le graphe (une seule clé, voisins cumulés),
  # donc cette fonction suppose des symboles uniques par grille, ce qui est le
  # cas pour les claviers numérique et directionnel de ce puzzle.
  #
  # @param grid [Array<Array<String>>] grille rectangulaire de symboles, les
  #   cases vides étant représentées par une chaîne vide ''
  # @return [Hash{String => Set<String>}] pour chaque symbole, l'ensemble de
  #   ses voisins directs sur la grille
  #
  # @example
  #   grid = [
  #     ['1', '2', '3'],
  #     ['4', '5', '6']
  #   ]
  #   build_graph(grid)
  #   # => {"1"=>#<Set: {"4", "2"}>,
  #   #     "2"=>#<Set: {"5", "1", "3"}>,
  #   #     "3"=>#<Set: {"6", "2"}>,
  #   #     "4"=>#<Set: {"1", "5"}>,
  #   #     "5"=>#<Set: {"2", "4", "6"}>,
  #   #     "6"=>#<Set: {"3", "5"}>}
  def self.build_graph(grid)
    graph = Hash.new { |h, k| h[k] = Set.new }
    grid.each_with_index do |row, y|
      row.each_with_index do |cell, x|
        next if cell == ''
        [[y + 1, x], [y - 1, x], [y, x + 1], [y, x - 1]].each do |ny, nx|
          next if ny < 0 || ny >= grid.size
          next if nx < 0 || nx >= grid[ny].size
          neighbor = grid[ny][nx]
          next if neighbor == ''
          graph[cell] << neighbor
        end
      end
    end
    graph
  end

  # =====================================================================
  # Critère de franchissement
  # =====================================================================
  # Normalise l'argument +passable+ en un lambda (from_char, to_char) -> bool.
  # Accepte :
  #   nil            -> tout sauf le mur (comportement historique)
  #   String         -> liste blanche de caractères, ex: ".oO"
  #   Array          -> liste blanche, ex: [".", "o"]
  #   Regexp         -> le caractère cible doit matcher
  #   Proc arite 1   -> recoit le caractère cible
  #   Proc arite 2   -> recoit (caractère courant, caracèere cible)
  def self.build_passable(passable, wall)
    case passable
    when nil
      ->(_from, to) { to != wall }
    when Proc
      passable.arity == 1 ? ->(_from, to) { passable.call(to) } : passable
    when Regexp
      ->(_from, to) { passable.match?(to) }
    when String
      allowed = passable.chars
      ->(_from, to) { allowed.include?(to) }
    when Array
      allowed = passable
      ->(_from, to) { allowed.include?(to) }
    else
      if passable.respond_to?(:include?)
        ->(_from, to) { passable.include?(to) }
      else
        raise ArgumentError, "passable: type non supporte (#{passable.class})"
      end
    end
  end

  # Trouve le chemin minimal entre deux points dans une grille 2D (BFS).
  # Les cases praticables sont determinees par +passable+, ou a defaut par
  # tout caractere different de +wall+.
  # Retourne le nombre de pas et la liste des positions traversees.
  #
  # @param grid   [Array<Array<String>>] grille de caractères
  # @param start  [Array(Integer,Integer)] position de depart [row, col]
  # @param goal   [Array(Integer,Integer)] position d'arrivee [row, col]
  # @param wall   [String] caractère considéré comme un mur (par defaut "#")
  # @param passable [nil, String, Array, Regexp, Proc] critère de franchissement
  # @param diagonal [Boolean] autorise les deplacements en diagonale (par defaut false)
  # @return [Array(Integer, Array<Array(Integer,Integer)>), nil]
  #   [nombre_de_pas, chemin] ou nil si aucun chemin n'existe
  #
  # @example Sans diagonale (4-directionnelle)
  #   grid = [
  #     [".", ".", ".", "#"],
  #     ["#", ".", "#", "."],
  #     [".", ".", ".", "."]
  #   ]
  #   Utils.bfs_grid_path(grid, [0, 0], [2, 3])
  #   # => [5, [[0,0],[0,1],[1,1],[2,1],[2,2],[2,3]]]
  #
  # @example Liste blanche de caracteres
  #   Utils.bfs_grid_path(grid, [0, 0], [2, 3], passable: ".oS")
  #
  # @example Denivele croissant de 1 max (AoC 2022 jour 12)
  #   Utils.bfs_grid_path(grid, s, e,
  #     passable: ->(from, to) { elevation(to) - elevation(from) <= 1 })
  def self.bfs_grid_path(grid, start, goal, wall: "#", passable: nil, diagonal: false)
    start = start.split(",").map(&:to_i) if start.is_a?(String)
    goal = goal.split(",").map(&:to_i) if goal.is_a?(String)
    return [0, [start]] if start == goal

    height, width = get_size_of_grid(grid)
    dirs = diagonal ? Utils.neighbors8(0, 0) : Utils.neighbors4(0, 0)
    can_pass = build_passable(passable, wall)

    visited = {}
    previous = {}
    queue = [start]
    visited[start] = true

    until queue.empty?
      row, col = queue.shift

      dirs.each do |dr, dc|
        nr, nc = row + dr, col + dc
        next if nr < 0 || nr >= height || nc < 0 || nc >= width
        next if visited[[nr, nc]]
        next unless can_pass.call(grid[row][col], grid[nr][nc])

        visited[[nr, nc]] = true
        previous[[nr, nc]] = [row, col]

        if [nr, nc] == goal
          path = []
          cur = goal
          while cur
            path.unshift(cur)
            cur = previous[cur]
          end
          return [path.size - 1, path]
        end

        queue << [nr, nc]
      end
    end

    nil
  end

  # Trouve tous les chemins depuis un nœud de départ (BFS complet).
  # Retourne un Hash {nœud => distance}.
  #
  # @param graph [Hash{Object => Set<Object>}] graphe
  # @param start [Object] nœud de départ
  # @return [Hash{Object => Integer}] distances depuis start
  #
  # @example
  #   graph = Utils.empty_graph
  #   graph[1] << 2
  #   graph[2] << 3
  #   graph[1] << 4
  #   Utils.bfs_distances(graph, 1)
  #   # => {1=>0, 2=>1, 4=>1, 3=>2}
  def self.bfs_distances(graph, start)
    distances = { start => 0 }
    queue = [[start, 0]]
    
    until queue.empty?
      node, dist = queue.shift
      
      graph[node].each do |neighbor|
        next if distances.key?(neighbor)
        
        distances[neighbor] = dist + 1
        queue << [neighbor, dist + 1]
      end
    end
    
    distances
  end 

  # Trouve tous les chemins depuis un noeud de depart (BFS complet).
  # Retourne un Hash {noeud => chemin complet depuis start}.
  #
  # @param graph [Hash{Object => Set<Object>}] graphe
  # @param start [Object] noeud de depart
  # @return [Hash{Object => Array<Object>}] chemin (liste de noeuds) depuis start
  #
  # @example
  #   graph = Utils.empty_graph
  #   graph[1] << 2
  #   graph[2] << 3
  #   graph[1] << 4
  #   Utils.bfs_distances_path(graph, 1)
  #   # => {1=>[1], 2=>[1, 2], 4=>[1, 4], 3=>[1, 2, 3]}
  def self.bfs_distances_path(graph, start)
    paths = { start => [start] }
    queue = [start]
    until queue.empty?
      node = queue.shift
      graph[node].each do |neighbor|
        next if paths.key?(neighbor)
        paths[neighbor] = paths[node] + [neighbor]
        queue << neighbor
      end
    end
    paths
  end

  # Trouve tous les chemins entre start et goal (DFS avec backtracking).
  # rule decide si un voisin peut etre ajoute au chemin en cours : elle recoit
  # (voisin, chemin_actuel) et renvoie vrai si on peut y aller. Par defaut, on ne
  # repasse jamais par un noeud deja dans le chemin.
  # Retourne nil si aucun chemin n'existe.
  #
  # @param graph [Hash{Object => Set<Object>}] graphe
  # @param start [Object] noeud de depart
  # @param goal [Object] noeud d'arrivee
  # @param rule [Proc] (noeud, chemin) -> Boolean
  # @return [Array<Array<Object>>, nil] liste des chemins, ou nil
  def self.all_paths(graph, start, goal, rule: ->(node, path) { !path.include?(node) })
    results = []
    path = [start]
    walk = lambda do |node|
      if node == goal
        results << path.dup
        return
      end
      graph[node].each do |neighbor|
        next unless rule.call(neighbor, path)
        path << neighbor
        walk.call(neighbor)
        path.pop
      end
    end
    walk.call(start)
    results.empty? ? nil : results
  end

  # Trouve la plus grande clique du graphe (Bron-Kerbosch avec pivot).
  # Retourne la liste des noeuds formant la clique maximum trouvée.
  #
  # @param graph [Hash{Object => Set<Object>}] graphe
  # @return [Array<Object>] liste des noeuds de la plus grande clique
  #
  # @example
  #   graph = Utils.empty_graph
  #   graph[1] << 2
  #   graph[2] << 1
  #   graph[1] << 3
  #   graph[3] << 1
  #   graph[2] << 3
  #   graph[3] << 2
  #   Utils.max_clique(graph)
  #   # => [1, 2, 3]
  def self.max_clique(graph)
    best = []
    bron_kerbosch(graph, Set.new, Set.new(graph.keys), Set.new, best)
    best
  end

  # Fonction récursive interne pour Bron-Kerbosch avec pivot.
  # R = clique en cours de construction
  # P = candidats restants (voisins communs de tous les noeuds de R)
  # X = noeuds déjà exclus (déjà testés dans une branche précédente)
  #
  # @param graph [Hash{Object => Set<Object>}] graphe
  # @param r [Set<Object>] clique en construction
  # @param p [Set<Object>] candidats
  # @param x [Set<Object>] exclus
  # @param best [Array<Object>] meilleure clique trouvee jusqu'ici (mutee sur place)
  # @return [void]
  def self.bron_kerbosch(graph, r, p, x, best)
    if p.empty? && x.empty?
      best.replace(r.to_a) if r.size > best.size
      return
    end

    pivot = (p | x).max_by { |node| graph[node].size }
    candidates = p - graph[pivot]
    candidates.each do |node|
      neighbors = graph[node]
      bron_kerbosch(graph, r | [node], p & neighbors, x & neighbors, best)
      p = p - [node]
      x = x | [node]
    end
  end

  # BFS (breadth-first search).
  #
  # @param graph [Hash{Object => Set<Object>}] graphe d’adjacence
  # @param start [Object] nœud de départ
  # @param goal [Object] nœud d’arrivée
  # @return [Integer, nil] distance minimale ou nil si inaccessible
  #
  # @example
  #   graph = Hash.new { |h,k| h[k] = Set.new }
  #   graph[1] << 2
  #   graph[2] << 3
  #   Utils.bfs(graph, 1, 3)
  #   # => 2
  def self.bfs(graph, start, goal)
    visited = Set.new
    queue = [[start, 0]]

    until queue.empty?
      node, dist = queue.shift
      return dist if node == goal

      next if visited.include?(node)
      visited << node

      graph[node].each do |neighbor|
        queue << [neighbor, dist + 1]
      end
    end
    nil
  end

  # Trouve le chemin le plus court entre +start+ et +goal+ en utilisant l'algorithme A*
  #
  # @param graph [Hash<String, Hash<String, Numeric>>] Graphe pondéré
  # @param start [String] Noeud de départ
  # @param goal [String] Noeud d'arrivée
  # @param heuristic [Proc] Fonction heuristique h(node, goal) -> Numeric
  # @return [Array(Numeric, Array<String>), nil] Distance totale et chemin, ou nil si pas de chemin
  #
  # @example
  #   graph = Utils.empty_weighted_graph
  #   graph["A"]["B"] = 4
  #   graph["A"]["C"] = 2
  #   h = ->(node, goal) { 0 } # Dijkstra si heuristique nulle
  #   dist, path = Utils.astar_path(graph, "A", "B", h)
  def self.astar_path(graph, start, goal, heuristic)
    distances = Hash.new(Float::INFINITY)
    distances[start] = 0
    previous = {}
    visited = Set.new
    queue = PQueue.new { |a, b| a[0] < b[0] }
    queue.push([heuristic.call(start, goal), start])
    until queue.empty?
      f, node = queue.pop
      g = distances[node]
      if node == goal
        path = []
        current = goal
        while current
          path.unshift(current)
          current = previous[current]
        end
        return [g, path]
      end
      next if visited.include?(node)
      visited << node
      graph[node].each do |neighbor, weight|
        new_g = g + weight
        if new_g < distances[neighbor]
          distances[neighbor] = new_g
          previous[neighbor] = node
          queue.push([new_g + heuristic.call(neighbor, goal), neighbor])
        end
      end
    end
    nil
  end

  # Trouve le chemin le plus long entre start et goal, sans repasser deux fois
  # par la même case (DFS avec backtracking). Contrairement à dijkstra/astar
  # qui cherchent le plus court chemin, cette fonction explore tous les chemins
  # simples possibles, donc à réserver aux petits graphes (quelques centaines
  # de nœuds). Pour un gros graphe (grille de type AoC), compresse-le d'abord
  # avec compress_graph pour ne garder que les intersections.
  #
  # @param graph [Hash{Object => Set<Object>}] graphe non pondéré,
  #   ou [Hash{Object => Hash{Object => Numeric}}] graphe pondéré
  # @param start [Object] nœud de départ
  # @param goal [Object] nœud d'arrivée
  # @return [Numeric, nil] longueur du plus long chemin, ou nil si aucun chemin
  #
  # @example Graphe non pondéré (longueur = nombre de pas)
  #   graph = Utils.empty_graph
  #   graph["A"] << "B" << "C"
  #   graph["B"] << "D"
  #   graph["C"] << "D"
  #   Utils.longest_path(graph, "A", "D")
  #   # => 2
  #
  # @example Graphe pondéré (longueur = somme des poids)
  #   graph = Utils.empty_weighted_graph
  #   graph["A"]["B"] = 5
  #   graph["A"]["C"] = 2
  #   graph["B"]["D"] = 3
  #   graph["C"]["D"] = 9
  #   Utils.longest_path(graph, "A", "D")
  #   # => 11 (A -> C -> D)
  # Note perf : en interne, les nœuds sont réindexés en entiers et les
  # visités suivis via un masque de bits (Integer) plutôt qu'un Set.
  # Sur un graphe compressé (quelques dizaines de nœuds), c'est nettement
  # plus rapide qu'un Set de coordonnées, sans rien changer à l'appel.
  def self.longest_path(graph, start, goal)
    nodes = graph.keys
    nodes << start unless nodes.include?(start)
    nodes << goal unless nodes.include?(goal)
    index_of = {}
    nodes.each_with_index { |node, i| index_of[node] = i }

    adjacency = Array.new(nodes.size) { [] }
    graph.each do |node, neighbors|
      i = index_of[node]
      if neighbors.is_a?(Hash)
        neighbors.each { |neighbor, w| adjacency[i] << [index_of[neighbor], w] }
      else
        neighbors.each { |neighbor| adjacency[i] << [index_of[neighbor], 1] }
      end
    end

    start_idx = index_of[start]
    goal_idx = index_of[goal]
    longest_path_walk(adjacency, start_idx, goal_idx, 1 << start_idx, 0)
  end

  # Méthode interne de longest_path : DFS avec masque de bits sur un graphe
  # déjà réindexé en entiers (adjacency[i] = [[voisin, poids], ...]).
  #
  # @param adjacency [Array<Array<Array(Integer, Numeric)>>] liste d'adjacence indexée
  # @param node [Integer] nœud courant
  # @param goal [Integer] nœud d'arrivée
  # @param visited [Integer] masque de bits des nœuds déjà visités
  # @param dist [Numeric] distance accumulée jusqu'à node
  # @return [Numeric, nil] meilleure distance trouvée à partir d'ici, ou nil
  def self.longest_path_walk(adjacency, node, goal, visited, dist)
    return dist if node == goal
    best = nil
    adjacency[node].each do |neighbor, w|
      bit = 1 << neighbor
      next if visited & bit != 0
      result = longest_path_walk(adjacency, neighbor, goal, visited | bit, dist + w)
      next if result.nil?
      best = result if best.nil? || result > best
    end
    best
  end

  # === Trouve le chemin simple le plus long entre deux points d'une grille 2D.
  # Un chemin simple ne repasse jamais deux fois sur la meme case.
  # Les cases praticables sont celles dont le caractere est different de +wall+.
  # Retourne le nombre de cases parcourues et la liste des positions traversees.
  #
  # ATTENTION : probleme NP-difficile, exploration exhaustive par backtracking.
  # Le temps de calcul explose sur les grilles ouvertes de grande taille.
  #
  # @param grid     [Array<Array<String>>] grille de caracteres
  # @param start    [Array(Integer,Integer)] position de depart [row, col]
  # @param goal     [Array(Integer,Integer)] position d'arrivee [row, col]
  # @param wall     [String] caractere considere comme un mur (par defaut "#")
  # @param diagonal [Boolean] autorise les deplacements en diagonale (par defaut false)
  # @param prune    [Boolean] coupe les branches d'ou l'arrivee n'est plus atteignable
  # @return [Array(Integer, Array<Array(Integer,Integer)>), nil]
  #   [nombre_de_cases, chemin] ou nil si aucun chemin n'existe
  #
  # @example Sans diagonale (4-directionnelle)
  #   grid = [
  #     [".", ".", ".", "#"],
  #     ["#", ".", "#", "."],
  #     [".", ".", ".", "."]
  #   ]
  #   Utils.longest_path_grid(grid, [0, 0], [2, 3])
  #   # => [7, [[0,0],[0,1],[0,2],[1,1],[2,1],[2,0]... ]]
  #
  # @example Point de depart == arrivee
  #   Utils.longest_path_grid(grid, [0, 0], [0, 0])
  #   # => [1, [[0,0]]]
  #
  # @example Chemin impossible (arrivee bloquee)
  #   Utils.longest_path_grid(grid, [0, 0], [0, 3])
  #   # => nil
  def self.longest_path_grid(grid, start, goal, wall: "#", diagonal: false, prune: true)
    start = start.split(",").map(&:to_i) if start.is_a?(String)
    goal = goal.split(",").map(&:to_i) if goal.is_a?(String)
    height, width = get_size_of_grid(grid)

    return nil if start[0] < 0 || start[0] >= height || start[1] < 0 || start[1] >= width
    return nil if goal[0] < 0 || goal[0] >= height || goal[1] < 0 || goal[1] >= width
    return nil if grid[start[0]][start[1]] == wall
    return nil if grid[goal[0]][goal[1]] == wall
    return [1, [start]] if start == goal

    dirs = diagonal ? Utils.neighbors8(0, 0) : Utils.neighbors4(0, 0)

    visited = {start => true}
    path = [start]
    best_len = 0
    best_path = nil

    reachable = lambda do |from|
      seen = {from => true}
      queue = [from]
        until queue.empty?
        row, col = queue.shift
        return true if [row, col] == goal
        dirs.each do |dr, dc|
        nr = row + dr
        nc = col + dc
        next if nr < 0 || nr >= height || nc < 0 || nc >= width
        next if grid[nr][nc] == wall
        next if visited[[nr, nc]]
        next if seen[[nr, nc]]
        seen[[nr, nc]] = true
        queue << [nr, nc]
      end
    end
    false
  end

  # --- DFS avec backtracking
  walk = lambda do |row, col|
    if [row, col] == goal
      if path.size > best_len
        best_len = path.size
        best_path = path.dup
      end
      return
    end

    return if prune && !reachable.call([row, col])

    dirs.each do |dr, dc|
    nr = row + dr
    nc = col + dc
    next if nr < 0 || nr >= height || nc < 0 || nc >= width
    next if grid[nr][nc] == wall
    next if visited[[nr, nc]]

    visited[[nr, nc]] = true
    path << [nr, nc]

    walk.call(nr, nc)

    path.pop
    visited.delete([nr, nc])
    end
  end

  walk.call(start[0], start[1])

  best_path ? [best_len, best_path] : nil
  end

  # Compresse un graphe non pondéré en ne gardant que les nœuds "intéressants"
  # (les nœuds passés dans keep, plus tous ceux qui ont 3 voisins ou plus, donc
  # les intersections). Les couloirs entre deux intersections deviennent une
  # seule arête pondérée par sa longueur. Indispensable avant un longest_path
  # sur une grille type AoC (des milliers de nœuds -> quelques dizaines).
  #
  # @param graph [Hash{Object => Set<Object>}] graphe non pondéré (issu par ex. de matrix_to_graph)
  # @param keep [Array<Object>] nœuds à garder en plus des intersections (ex: start et goal)
  # @return [Hash{Object => Hash{Object => Integer}}] graphe pondéré compressé
  #
  # @example
  #   graph = Utils.matrix_to_graph(matrix, passable: ->(c) { c != "#" })
  #   compressed = Utils.compress_graph(graph, keep: [depart, arrivee])
  #   Utils.longest_path(compressed, depart, arrivee)
  def self.compress_graph(graph, keep: [])
    junctions = graph.keys.select { |node| graph[node].size >= 3 } | keep
    junctions_set = Set.new(junctions)
    compressed = empty_weighted_graph

    junctions.each do |start_node|
      graph[start_node].each do |first_step|
        prev = start_node
        current = first_step
        dist = 1
        until junctions_set.include?(current)
          next_step = graph[current].find { |n| n != prev }
          break if next_step.nil?
          prev = current
          current = next_step
          dist += 1
        end
        compressed[start_node][current] = dist if junctions_set.include?(current)
      end
    end

    compressed
  end

  # FONCTIONS SPÉCIFIQUES À L'ADVENT OF CODE


  # Affiche dans la color souhaitée un texte
  # @param color la couleur souhaitée
  # @parem text le texte à afficher
  # @return nil
  # @example
  #   my_puts(:green, "Hello world !")
  #   => Hello world ! (mais en vert)
  def self.my_puts(color, text)
    puts "#{COLOR[color]}#{text}#{COLOR[:nc]}"
  end


  # Soumet une réponse à l'Advent of Code via l'API
  #
  # @param year [Integer] l'année de l'événement (ex: 2024)
  # @param day [Integer] le jour du calendrier (1-25)
  # @param level [Integer] le niveau de la partie (1 ou 2)
  # @param answer [Integer, String] la réponse calculée à soumettre
  # @param session_cookie [String] le cookie de session pour l'authentification
  # @return [void] affiche le résultat de la soumission
  def self.submit_answer(year, day, level, answer, session_cookie)
    uri = URI("https://adventofcode.com/#{year}/day/#{day}/answer")
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true
    http.verify_mode = OpenSSL::SSL::VERIFY_PEER
    request = Net::HTTP::Post.new(uri)
    request['Cookie'] = "session=#{session_cookie}"
    request['User-Agent'] = "ruby-script by Nael"
    request.set_form_data({level:, answer:}) # (comme un compact en php pour array)
    response = http.request(request)
    my_puts(:green, "HTTP #{response.code}")
    parse_response(response.body)
  end

  # Analyse la réponse HTML de l'Advent of Code et affiche le résultat coloré
  #
  # @param html [String] le contenu HTML de la réponse du serveur
  # @return [void] affiche le message approprié selon le résultat
  def self.parse_response(html)
    if html.include?("That's the right answer")
      my_puts(:green, "OK !")
    elsif html.include?("That's not the right answer")
      my_puts(:red, "KO !")
      if html.include?("too high")
        my_puts(:yellow, "Trop haut !")
      elsif html.include?("too low")
        my_puts(:yellow, "Trop bas !")
      end
    elsif html.include?("You gave an answer too recently")
      my_puts(:yellow, "Réponse donnée trop récemment ! Il faut attendre un peu.")
    elsif html.include?("Did you already complete it")
      my_puts(:green, "Niveau déjà complété")
    else
      my_puts(:red, "Réponse inattendue...")
      puts html[0..500]
    end
  end

  # Récupère le cookie de session depuis le fichier .cookie.txt
  #
  # @return [String] le cookie de session (première ligne du fichier)
  def self.get_cookie
    read_lines(COOKIE_PATH)[0].strip
  rescue Errno::ENOENT
    raise "Fichier .cookie.txt introuvable."
  rescue => e
    raise "Erreur lors de la lecture du cookie : #{e.message}"
  end

end
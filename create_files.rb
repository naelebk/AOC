#!/usr/bin/env ruby
require 'fileutils'

abort "Erreur, mauvais nombre d'arguments. 0 ou 1" if ARGV.size > 1

year = ARGV.empty? ? Time.now.year : Integer(ARGV[0], exception: false)
abort "Erreur, l'année doit être un nombre" unless year

# depuis 2025 on est passé à 12 jours au lieu de 25...
last_day = year >= 2025 ? 12 : 25

def part_template(year, day, level, padded)
  <<~RUBY
    #!/usr/bin/env ruby
    # part#{level}.rb
    require_relative '../../utils.rb'

    Utils.time {
      YEAR = #{year}
      DAY = #{day}
      LEVEL = #{level}

      input = Utils.read_lines('day#{padded}-input.txt')
      sum = 0

      #cookie = Utils.get_cookie
      #Utils.submit_answer(YEAR, DAY, LEVEL, sum, cookie)
    }
  RUBY
end

def makefile_template(year, day, padded)
  <<~MAKE
    COOKIE = $(shell cat ../../.cookie.txt)
    YEAR = #{year}
    DAY = #{day}
    DAY_ROW = #{padded}

    .PHONY: input

    input:
    \t@curl -s "https://adventofcode.com/$(YEAR)/day/$(DAY)/input" -H "Cookie: session=$(COOKIE)" -H "User-Agent: bash-script by Nael" -o "day$(DAY_ROW)-input.txt" && echo "Input day$(DAY) récupéré" || echo "Erreur day$(DAY)"

    first:
    \truby part1.rb

    second:
    \truby part2.rb
  MAKE
end

# on n'écrase jamais un fichier existant pour ne pas perdre une solution déjà écrite
def create_file(path, content = '', mode = 0o644)
  return if File.exist?(path)
  File.write(path, content)
  File.chmod(mode, path)
end

(1..last_day).each do |day|
  padded = format('%02d', day)
  dir = File.join(year.to_s, "day#{padded}")
  FileUtils.mkdir_p(dir)

  levels = day == last_day ? [1] : [1, 2]
  levels.each do |level|
    create_file(File.join(dir, "part#{level}.rb"), part_template(year, day, level, padded), 0o755)
  end
  create_file(File.join(dir, 'Makefile'), makefile_template(year, day, padded))
  create_file(File.join(dir, 'README.txt'), '', 0o755)
  create_file(File.join(dir, "day#{padded}-sample-input.txt"), '', 0o755)
  create_file(File.join(dir, "day#{padded}-input.txt"), '', 0o755)
end
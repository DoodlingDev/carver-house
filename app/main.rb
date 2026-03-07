# prints debugging statements about require calls
# $gtk.debug_require!
puts "\n\n🚀 started from scratch: #{Time.now}"

require "falkor/falkor"
Falkor::Utils::Require.recursive_from "app"

# rubocop:disable Style/GlobalVars
$g = Falkor::Game.new(initial_stage: :random_five_with_visualisation)

$g[:tile_size] = 12
$g[:debug_config] = {
  show_walls_bitmask_string: true
}

# Useful console messages

# allows for opening the dragonruby console with `
$gtk.enable_console

def tick(_)
  $g.tick
end
# rubocop:enable Style/GlobalVars

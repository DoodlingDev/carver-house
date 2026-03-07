class RandomFiveWithVisualisation < Falkor::Stage
  def tick
    @game[:map] ||= Falkor::CellMap.new((@game.vw / @game[:tile_size]).to_i, (@game.vh / @game[:tile_size]).to_i) do |x, y|
      tile_color = (Numeric.rand > 0.6) ? "blue" : "white"
      Falkor::Element.new(
        x: x * @game[:tile_size] + ((@game.vw % @game[:tile_size]) / 2),
        y: y * @game[:tile_size],
        size: @game[:tile_size],
        path: "sprites/mockups/tile__#{tile_color}.png"
      )
    end
  end

  def draw
    # puts "drawing"
    @game[:map].each do |cell, x, y|
      @game.draw(cell)
      bitmask = 0
      neighbors = @game[:map].neighbors(x, y)

      bitmask += 2 if neighbors[:north]&.path == cell.path
      bitmask += 16 if neighbors[:east]&.path == cell.path
      bitmask += 64 if neighbors[:south]&.path == cell.path
      bitmask += 8 if neighbors[:west]&.path == cell.path

      if neighbors[:north_west]&.path == cell.path &&
          neighbors[:north]&.path == cell.path &&
          neighbors[:west]&.path == cell.path
        bitmask += 1
      end

      if neighbors[:north_east]&.path == cell.path &&
          neighbors[:north]&.path == cell.path &&
          neighbors[:east]&.path == cell.path
        bitmask += 4
      end

      if neighbors[:south_east]&.path == cell.path &&
          neighbors[:south]&.path == cell.path &&
          neighbors[:east]&.path == cell.path
        bitmask += 128
      end

      if neighbors[:south_west]&.path == cell.path &&
          neighbors[:south]&.path == cell.path &&
          neighbors[:west]&.path == cell.path
        bitmask += 32
      end

      wall_color = (cell.path == "sprites/mockups/tile__blue.png") ? "white" : "black"

      @game.draw Falkor::Element.new(
        x: cell.x,
        y: cell.y,
        size: @game[:tile_size],
        path: "sprites/mockups/walls__#{wall_color}--#{bitmask.to_s(2).rjust(8, "0")}.png",
        angle_anchor_x: 0.5,
        angle_anchor_y: 0.5,
        a: 100
      )
    end
  end
end

# line_type = nil
# angle = 0
#
# if x == 0 && y == 0
#   line_type = "corner"
#   angle = 90
# elsif x == @game[:map].width - 1 && y == 0
#   line_type = "corner"
#   angle = 180
# elsif x == 0 && y == @game[:map].height - 1
#   line_type = "corner"
# elsif x == @game[:map].width - 1 && y == @game[:map].height - 1
#   line_type = "corner"
#   angle = -90
# elsif y == @game[:map].height - 1
#   line_type = "wall"
#   angle = -90
# elsif x == @game[:map].width - 1
#   line_type = "wall"
#   angle = 180
# elsif x == 0
#   line_type = "wall"
# elsif y == 0
#   line_type = "wall"
#   angle = 90
# end
#
# unless line_type.nil?
#   @game.draw Falkor::Element.new(
#     x: cell.x,
#     y: cell.y,
#     size: @game[:tile_size],
#     path: "sprites/mockups/line__black--#{line_type}.png",
#     angle_anchor_x: 0.5,
#     angle_anchor_y: 0.5,
#     a: 100,
#     angle: angle
#   )
# end

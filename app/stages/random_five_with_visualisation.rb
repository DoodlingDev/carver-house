class RandomFiveWithVisualisation < Falkor::Stage
  def tick
    @game[:map] ||= TileMap.new(
      vh: @game.vh,
      vw: @game.vw,
      tile_size: @game[:tile_size]
    )

    # change the grid state with a step
    if @game.tick_num % 20
      tile = @game[:map].random_cell
      tile.value = :room
      @game[:map].enqueue_update_with_neighbors(tile)
    end

    # make sure to update the grid after
    @game[:map].update_all
  end

  def draw
    # draw the grid
    @game[:map].each do |tile|
      tile.draw(@game)
    end
  end
end

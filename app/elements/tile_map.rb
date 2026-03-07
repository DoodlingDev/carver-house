class TileMap < Falkor::CellMap
  def initialize(vh:, vw:, tile_size:)
    @vh = vh
    @vw = vw
    @tile_size = tile_size
    @h_offset = ((@vw % @tile_size) / 2)
    @v_offset = ((@vh % @tile_size) / 2)
    @update_queue = []

    super(
      # width
      (@vw / @tile_size).to_i,

      # height
      (@vh / @tile_size).to_i

    ) do |col, row|
      new_tile(col, row)
    end
  end

  private

  def new_tile(col, row)
    Tile.new(
      col: col,
      row: row,
      x: (col * @tile_size) + @h_offset,
      y: (row * @tile_size) + @v_offset,
      size: @tile_size
    ).tap { |tile| enqueue_update tile }
  end

  def enqueue_update(tile)
    @update_queue << tile
  end

  def enqueue_update_with_neighbors(tile)
    @update_queue << tile
    neighbors(tile.col, tile.row).values.each do |neighbor|
      @update_queue << neighbor if neighbor
    end
  end

  def update_all
    update = ""
    @update_queue.uniq.each do |tile|
      update = "#{update} tile"
      update_wall_bitmask(tile)
    end

    puts update
    @update_queue = []
  end

  def update_wall_bitmask(tile)
    bitmask = 0
    neighbor_tiles = neighbors(tile.col, tile.row)

    bitmask += 2 if neighbor_tiles[:north]&.value == tile.value
    bitmask += 16 if neighbor_tiles[:east]&.value == tile.value
    bitmask += 64 if neighbor_tiles[:south]&.value == tile.value
    bitmask += 8 if neighbor_tiles[:west]&.value == tile.value

    if neighbor_tiles[:north_west]&.value == tile.value &&
        neighbor_tiles[:north]&.value == tile.value &&
        neighbor_tiles[:west]&.value == tile.value
      bitmask += 1
    end

    if neighbor_tiles[:north_east]&.value == tile.value &&
        neighbor_tiles[:north]&.value == tile.value &&
        neighbor_tiles[:east]&.value == tile.value
      bitmask += 4
    end

    if neighbor_tiles[:south_east]&.value == tile.value &&
        neighbor_tiles[:south]&.value == tile.value &&
        neighbor_tiles[:east]&.value == tile.value
      bitmask += 128
    end

    if neighbor_tiles[:south_west]&.value == tile.value &&
        neighbor_tiles[:south]&.value == tile.value &&
        neighbor_tiles[:west]&.value == tile.value
      bitmask += 32
    end

    tile.bitmask = bitmask
  end
end

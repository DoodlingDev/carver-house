class Tile
  attr_reader :value
  attr_reader :wall_bitmask
  attr_reader :col, :row

  def initialize(col:, row:, x:, y:, size:)
    @col = col
    @row = row
    @x = x
    @y = y
    @size = size
    @value = :empty
    @wall_bitmask = 0

    @background = Falkor::Element.new(
      x: @x,
      y: @y,
      size: @size,
      path: bg_path
    )

    @overlay = Falkor::Element.new(
      x: @x,
      y: @y,
      size: @size,
      path: wall_bitmask_path,
      a: 100
    )
  end

  def value=(value)
    @value = value
    @background.path = bg_path
  end

  def bitmask=(bitmask)
    @wall_bitmask = bitmask
    @overlay.path = wall_bitmask_path
  end

  def draw(game)
    game.draw @background
    game.draw @overlay
  end

  def to_s
    "{ bitmask: #{wall_bitmask_path} }"
  end

  private

  def wall_bitmask_path
    "sprites/mockups/walls__#{wall_color}--#{@wall_bitmask.to_s(2).rjust(8, "0")}.png"
  end

  def wall_color
    case @value
    when :empty
      "black"
    else
      "white"
    end
  end

  def bg_path
    case @value
    when :room
      "sprites/mockups/tile__blue.png"
    else
      "sprites/mockups/tile__white.png"
    end
  end
end

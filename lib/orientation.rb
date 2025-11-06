# frozen_string_literal: true

class Orientation
  ORIENTATIONS = {
    N: :north,
    E: :east,
    S: :south,
    W: :west
  }.freeze

  def self.create(direction)
    case direction.to_sym
    when :N then North.new
    when :E then East.new
    when :S then South.new
    when :W then West.new
    else raise ArgumentError, "Invalid orientation: #{direction}"
    end
  end

  def delta
    raise NotImplementedError
  end

  def turn_left
    raise NotImplementedError
  end

  def turn_right
    raise NotImplementedError
  end

  def to_sym
    raise NotImplementedError
  end

  def to_s
    to_sym.to_s
  end
end

# North orientation (0, +1 movement)
class North < Orientation
  def delta
    [0, 1]
  end

  def turn_left
    West.new
  end

  def turn_right
    East.new
  end

  def to_sym
    :N
  end
end

# East orientation (+1, 0 movement)
class East < Orientation
  def delta
    [1, 0]
  end

  def turn_left
    North.new
  end

  def turn_right
    South.new
  end

  def to_sym
    :E
  end
end

# South orientation (0, -1 movement)
class South < Orientation
  def delta
    [0, -1]
  end

  def turn_left
    East.new
  end

  def turn_right
    West.new
  end

  def to_sym
    :S
  end
end

# West orientation (-1, 0 movement)
class West < Orientation
  def delta
    [-1, 0]
  end

  def turn_left
    South.new
  end

  def turn_right
    North.new
  end

  def to_sym
    :W
  end
end

# frozen_string_literal: true

class Grid
  attr_reader :width, :height

  def initialize(width: 6, height: 6)
    @width = width
    @height = height
  end

  def valid_position?(x, y) # rubocop:disable Naming/MethodParameterName
    x.between?(0, width - 1) && y.between?(0, height - 1)
  end
end

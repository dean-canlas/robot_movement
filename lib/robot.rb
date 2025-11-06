# frozen_string_literal: true

require_relative 'grid'
require_relative 'orientation'

class Robot
  attr_reader :x, :y, :orientation

  def initialize(grid)
    @grid = grid
    @x = nil
    @y = nil
    @orientation = nil
  end

  def place(x, y, direction) # rubocop:disable Naming/MethodParameterName,Naming/PredicateMethod
    return false unless @grid.valid_position?(x, y)

    @x = x
    @y = y
    @orientation = Orientation.create(direction)
    true
  end

  def placed?
    !@x.nil? && !@y.nil? && !@orientation.nil?
  end

  def move!
    return false unless placed?

    dx, dy = @orientation.delta
    new_x = @x + dx
    new_y = @y + dy

    return false unless @grid.valid_position?(new_x, new_y)

    @x = new_x
    @y = new_y
    true
  end

  def left!
    return false unless placed?

    @orientation = @orientation.turn_left
    true
  end

  def right!
    return false unless placed?

    @orientation = @orientation.turn_right
    true
  end

  def report
    return nil unless placed?

    "#{@x},#{@y},#{@orientation}"
  end
end

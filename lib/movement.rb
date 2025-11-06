# frozen_string_literal: true

require_relative 'robot'
require_relative 'grid'

class Movement
  def initialize(grid: Grid.new)
    @robot = Robot.new(grid)
  end

  def execute(command) # rubocop:disable Metrics/MethodLength
    command = command.strip.upcase

    case command
    when /^PLACE\s+(\d+)\s*,\s*(\d+)\s*,\s*([NESW])$/
      @robot.place(::Regexp.last_match(1).to_i, ::Regexp.last_match(2).to_i,
                   ::Regexp.last_match(3).to_sym)
      nil
    when 'MOVE'
      @robot.move!
      nil
    when 'LEFT'
      @robot.left!
      nil
    when 'RIGHT'
      @robot.right!
      nil
    when 'REPORT'
      @robot.report
    else # rubocop:disable Style/EmptyElse
      # Invalid commands are silently ignored
      nil
    end
  end

  def run
    puts 'Robot Movement simulation started. ' \
         'Enter commands (PLACE X,Y,O / MOVE / LEFT / RIGHT / REPORT)'
    puts

    while (line = gets)
      output = execute(line)
      puts "Output: #{output}" if output
    end
  end

  def process_commands(commands)
    outputs = []
    commands.each do |command|
      output = execute(command)
      outputs << output if output
    end
    outputs
  end
end

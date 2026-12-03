# frozen_string_literal: true

require_relative 'robot'

program = File.read('input')
robot = Robot.new(program)

puts robot.execute

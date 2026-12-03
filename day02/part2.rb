require_relative 'rearranger'
require_relative 'robot'

program = File.read('input')
rearranged = Rearranger.new(program).rearrange
robot = Robot.new(rearranged)

puts robot.execute

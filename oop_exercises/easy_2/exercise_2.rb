# August 5, 2025        Fix the Program - Drivable

# Correct the following program so it will work properly. Assume that the Car class has a complete implementation; just make the smallest possible change to ensure that cars have access to the drive method.

module Drivable
  def drive
    puts "Driving!"
  end
end

class Car
  include Drivable
end

bobs_car = Car.new
bobs_car.drive

# Changed the class method drive to an instance method by removing self
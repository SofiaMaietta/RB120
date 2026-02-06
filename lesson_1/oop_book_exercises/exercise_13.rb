# Chapter: Inheritance 

# Move all of the methods from the MyCar class that also pertain to the MyTruck class into the Vehicle class. Make sure that all of your previous method calls are working when you are finished.

module Diesel_Acceptable 
  def diesel
    "I can take diesel in my engine!"
  end 
end 

class Vehicle 

  attr_accessor :year, :model, :color

  @@number_of_objects = 0

  def initialize(year, model, color)
    @year = year 
    @model = model 
    @color = color 
    @current_speed = 0 
    @@number_of_objects += 1
  end 

  def self.total_number_of_objects
    "There are #{@@number_of_objects} total vehicles created that inherit from the Vehicle superclass."
  end

  def speed_up(number)
    @current_speed += number 
    puts "You push the gas and accelerate #{number} mph."
  end 

  def brake(number)
    @current_speed -= number 
    puts "You push the brake and decelerate #{number} mph."
  end 

  def current_speed
    puts "You are now going #{@current_speed} mph."
  end 

  def shut_down
    @current_speed = 0
    puts "You shut the car off."
  end 

  def spray_paint(color)
    self.color = color 
    puts "Your new #{color} paint job looks great!"
  end

  def self.gas_mileage(miles, gallons)
    puts "#{miles / gallons} miles per gallon of gas."
  end 
end 

class MyCar < Vehicle
  NUMBER_OF_DOORS = 4
  def to_s 
    "My car is a #{color} #{year} #{model}!"
  end
end 

class MyTruck < Vehicle 
  include Diesel_Acceptable
  NUMBER_OF_DOORS = 2
  def to_s 
    "My truck is a #{color} #{year} #{model}!"
  end
end 

lumina = MyCar.new(1997, 'chevy lumina', 'white')

lumina.speed_up(20)
lumina.current_speed
lumina.speed_up(20)
lumina.current_speed
lumina.brake(20)
lumina.current_speed
lumina.brake(20)
lumina.current_speed
lumina.shut_down

MyCar.gas_mileage(80, 10)
lumina.spray_paint("red")
puts lumina

puts MyCar.ancestors
puts MyTruck.ancestors
puts Vehicle.ancestors
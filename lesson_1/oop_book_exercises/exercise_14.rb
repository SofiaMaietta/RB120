# Chapter: Inheritance 

# Write a method called age that calls a private method to calculate the age of the vehicle. 

# Make sure the private method is not available from outside of the class. You'll need to use Ruby's built-in Time class to help.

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
    puts "You're getting #{miles / gallons} miles per gallon of gas."
  end 

  def age 
    "Your vehicle is #{years_old} years old."
  end 

  private 

  def years_old 
    Time.now.year - self.year 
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

puts lumina.age 
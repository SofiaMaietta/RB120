# Chapter: Inheritance 

# Create a superclass called Vehicle for your MyCar class to inherit from and move the behavior that isn't specific to the MyCar class to the superclass. 

# Create a constant in your MyCar class that stores information about the vehicle that makes it different from other types of Vehicles.

# Then create a new class called MyTruck that inherits from your superclass that also has a constant defined that separates it from the MyCar class in some way.

class Vehicle 

  attr_accessor :year, :model, :color

  def initialize(year, model, color)
    @year = year 
    @model = model 
    @color = color 
    @current_speed = 0 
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
  NUMBER_OF_DOORS = 2
  def to_s 
    "My truck is a #{color} #{year} #{model}!"
  end
end 

lumina = MyCar.new(1997, "chevy lumina", "white")
raptor = MyTruck.new(2022, "ford raptor", "blue")

puts lumina 
puts raptor 
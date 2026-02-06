# Override the to_s method to create a user friendly print out of your object.

class MyCar 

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

  def to_s 
    "My car is a #{color} #{year} #{model}!"
  end

end 

lumina = MyCar.new(1997, "chevy lumina", "white")

p lumina.to_s  # => My car is a white 1997 chevy lumina!

puts lumina    # => My car is a white 1997 chevy lumina!

# The puts method invokes our custom to_s method automatically, so lines 50 and 52 both have the same output
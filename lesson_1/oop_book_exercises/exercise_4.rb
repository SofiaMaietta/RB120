# 1. Add an accessor method to your MyCar class to change and view the color of your car. 
# 2. Then add an accessor method that allows you to view, but not modify, the year of your car.

class MyCar 

  attr_accessor :color 
  attr_reader :year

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
end 

lumina = MyCar.new(1997, 'chevy lumina', 'white')

puts lumina.color # => white
lumina.color = "black"
puts lumina.color # => black

puts lumina.year # => 1997
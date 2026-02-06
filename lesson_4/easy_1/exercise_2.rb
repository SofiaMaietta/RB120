# September 8, 2025

# If we have a Car class and a Truck class and we want to be able to go_fast, how can we add the ability for them to go_fast using the module Speed? How can you check if your Car or Truck can now go fast?

# First, include / mix the module into both the Truck and Car classes. To check, you can instantiate a new Truck and Car object, and invoke the go_fast instance method on both objects. 

module Speed
  def go_fast
    puts "I am a #{self.class} and going super fast!"
  end
end

class Car
  include Speed
  def go_slow
    puts "I am safe and driving slow."
  end
end

class Truck
  include Speed
  def go_very_slow
    puts "I am a heavy truck and like going very slow."
  end
end

chevy = Truck.new 
corolla = Car.new 

chevy.go_fast
corolla.go_fast
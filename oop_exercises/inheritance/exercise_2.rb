# July 29, 2025       Start the Engine (Part 1)

# Change the following code so that creating a new Truck automatically invokes #start_engine.

class Vehicle
  attr_reader :year

  def initialize(year)
    @year = year
  end
end

class Truck < Vehicle
  def initialize(year)
    super
    start_engine
  end

  def start_engine
    puts 'Ready to go!'
  end
end

truck1 = Truck.new(1994)
puts truck1.year

# When you invoke #super within a method, Ruby looks in the inheritance hierarchy for a method with the same name. In the solution, we use #super to invoke Vehicle#initialize, then we invoke #start_engine. Invoking #super without parentheses passes all arguments to Vehicle#initialize.
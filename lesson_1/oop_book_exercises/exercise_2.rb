# What is a module? What is its purpose? How do we use them with our classes? Create a module for the class you created in exercise 1 and include it properly.

# A module is a collection of behaviors that we can use in various classes by employing mixins. We can mix in a module to a class by using the `include` method invocation. 

# LS Answer: "A module allows us to group reusable code into one place. We use modules in our classes by using the include method invocation, followed by the module name. Modules are also used as a namespace."

module Measure
  def measure(ingredient)
    puts "Measuring #{ingredient}..."
  end 
end 

class Build
  include Measure
end 

class Bake 
  include Measure
end 

pie = Bake.new 
puts pie.measure("flour")

house = Build.new 
puts house.measure("nails")


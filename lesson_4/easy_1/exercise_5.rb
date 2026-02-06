# September 8, 2025

# Which of these two classes would create objects that would have an instance variable and how do you know?

class Fruit
  def initialize(name)
    name = name
  end
end

class Pizza
  def initialize(name)
    @name = name
  end
end

# The Pizza class, because that's the only class with an instance variable (prepended with an @)

# Another way to check is by calling the instance_variables method on the instance of the class. That way, we will be informed if the object has any instance variables and what they are:

hot_pizza = Pizza.new("cheese")
orange    = Fruit.new("clementine")

hot_pizza.instance_variables
# => [:@name]
orange.instance_variables
# => []
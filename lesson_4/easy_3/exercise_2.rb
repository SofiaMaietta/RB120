# September 9, 2025

# In the last question we had the following classes:

class Greeting
  def greet(message)
    puts message
  end
end

class Hello < Greeting
  def hi
    greet("Hello")
  end
end

class Goodbye < Greeting
  def bye
    greet("Goodbye")
  end
end

# If we call Hello.hi we get an error message. How would you fix this?

# You could define the hi method on the Hello class:

class Hello
  def self.hi
    greeting = Greeting.new
    greeting.greet("Hello")
  end
end
# September 9, 2025

# Given the class below, if we created a new instance of the class and then called to_s on that instance we would get something like "#<Cat:0x007ff39b356d30>"

class Cat
  attr_reader :type

  def initialize(type)
    @type = type
  end

  def to_s
    "I am a #{type} cat."
  end 
end

tabby = Cat.new("tabby")

puts tabby.to_s

# How could we go about changing the to_s output on this method to look like this: I am a tabby cat? (this is assuming that "tabby" is the type we passed in during initialization).

# You could add a custom to_s method as well as a getter method to retrieve the cat's type to interpolate the type into the string that our custom to_s method returns.
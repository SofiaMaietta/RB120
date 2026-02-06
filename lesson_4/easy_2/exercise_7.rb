# September 9, 2025

class Cat
  @@cats_count = 0

  def initialize(type)
    @type = type
    @age  = 0
    @@cats_count += 1
  end

  def self.cats_count
    @@cats_count
  end
end

# Explain what the @@cats_count variable does and how it works. What code would you need to write to test your theory?

# @@cats_count is a class variable and it tracks the number of Cat objects that are instantiated from this class. Within the initialize method is where we increment the value of the @@cats_count variable for each new object that is created.

# To test this, we can do the following:

fluffy = Cat.new("calico")
tabby = Cat.new("tabby")
flora = Cat.new("black")

p Cat.cats_count # => 3
# Why do we get this error and how do we fix it? 

# class Person
#   attr_reader :name
#   def initialize(name)
#     @name = name
#   end
# end

# bob = Person.new("Steve")
# bob.name = "Bob"

# test.rb:9:in `<main>': undefined method `name=' for
#   #<Person:0x007fef41838a28 @name="Steve"> (NoMethodError)


# We get this error because the accessor method that we have in the first line of our class only creates a getter method, and what we are trying to do on the last line of this code is invoke a setter method, which does not exist. 

# To fix this, we can change attr_reader to attr_writer which will create the setter method that we are trying to invoke. Or we could change it to attr_accessor to give us both getter and setter methods. This will allow us to successfully reassign the value of the @name instance variable from "Steve" to "Bob"

class Person
  attr_accessor :name
  def initialize(name)
    @name = name
  end
end

bob = Person.new("Steve")
p bob.name        # => "Steve"
bob.name = "Bob"
p bob.name        # => "Bob"
# Lecture: Classes and Objects 

# Continuing with our Person class definition, what does the below code print out?

# bob = Person.new("Robert Smith")
# puts "The person's name is: #{bob}"

# This code prints out: The person's name is: #<Person:0x000077007a058da8>

# This is because when we use string interpolation (as opposed to string concatenation), Ruby automatically calls the to_s instance method on the expression between the #{}. Every object in Ruby comes with a to_s inherited from the Object class. By default, it prints out some gibberish, which represents its place in memory.

# If we do not have a to_s method that we can use, we must construct the string in some other way. For instance, we can use:

# puts "The person's name is: " + bob.name        # => The person's name is: Robert Smith

# or

# puts "The person's name is: #{bob.name}"        # => The person's name is: Robert Smith

# If we added a to_s instance method, overriding the built in to_s method, like so:

  # def to_s
  #   name
  # end

# Then we would get the correct output: # => The person's name is: Robert Smith

class Person
  attr_accessor :first_name, :last_name

  def initialize(full_name)
    parse_full_name(full_name)
  end

  def name
    "#{first_name} #{last_name}".strip
  end

   def name=(full_name)
    parse_full_name(full_name)
  end

  private

  def parse_full_name(full_name)
    parts = full_name.split
    self.first_name = parts.first
    self.last_name = parts.size > 1 ? parts.last : ''
  end
end

bob = Person.new("Robert Smith")
puts "The person's name is: #{bob}"
# August 3, 2025        What's the Output?

# What output does this code print? Think about any undesirable effects occurring due to the invocation on line 21. Fix this class so that there are no surprises waiting in store for the unsuspecting developer.

class Pet
  attr_reader :name

  def initialize(name)
    @name = name.to_s
  end

  def to_s
    @name.upcase!
    "My name is #{@name}."
  end
end

name = 'Fluffy'
fluffy = Pet.new(name)
puts fluffy.name # "Fluffy"
puts fluffy # "My name is FLUFFY."
puts fluffy.name # "FLUFFY"
puts name # "FLUFFY"

# To fix this code:

class Pet
  attr_reader :name

  def initialize(name)
    @name = name.to_s
  end

  def to_s
    "My name is #{@name.upcase}."
  end
end

name = 'Fluffy'
fluffy = Pet.new(name)
puts fluffy.name # "Fluffy"
puts fluffy # "My name is FLUFFY."
puts fluffy.name # "Fluffy"
puts name # "Fluffy"

# The original version of #to_s uses String#upcase! which mutates its argument in place. This causes @name to be modified, which in turn causes name to be modified: this is because @name and name reference the same object in memory.


# Further Exploration:

class Pet
  attr_reader :name

  def initialize(name)
    @name = name.to_s
  end

  def to_s
    @name.upcase!
    "My name is #{@name}."
  end
end

name = 42
fluffy = Pet.new(name)
name += 1
puts fluffy.name # "42"
puts fluffy # "My name is 42"
puts fluffy.name # "42"
puts name # 43

# This code "works" because of that mysterious to_s call in Pet#initialize. However, that doesn't explain why this code produces the result it does. Can you?

# We see this output because when we instantiate fluffy, we assign the string "42" to the @name instance variable. After that, we reassign local variable name in the outer scope to 43, but this reassignment has no effect on what our @name instance variable references within our class. We only see the effect of this reassignment when we output local variable name on line 70.
# September 11, 2025

class Television
  def self.manufacturer
    # method logic
  end

  def model
    # method logic
  end
end

# What would happen if we called the methods like shown below?

tv = Television.new
tv.manufacturer # => NoMethodError, cannot call a class method on an instance of a class
tv.model # => executes correctly

Television.manufacturer # => executes correctly
Television.model # => NoMethodError, cannot call an instance method on a class
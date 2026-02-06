# September 9, 2025

# If we have the class below, what would you need to call to create a new instance of this class.

class Bag
  def initialize(color, material)
    @color = color
    @material = material
  end
end

# We would need to do something like this, remembering to pass in two arguments:

tote = Bag.new("tan", "canvas")
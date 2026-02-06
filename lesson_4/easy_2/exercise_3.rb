# September 9, 2025

# How do you find where Ruby will look for a method when that method is called? How can you find an object's ancestors?

# You can find this by calling the ancestors method on any class. If the method appears nowhere in the chain then Ruby will raise a NoMethodError which will tell you a matching method cannot be found anywhere in the chain.

# Keep in mind this is a class method and it will not work if you call this method on an instance of a class. 

module Taste
  def flavor(flavor)
    puts "#{flavor}"
  end
end

class Orange
  include Taste
end

class HotSauce
  include Taste
end

p HotSauce.ancestors
p Orange.ancestors

# What is the lookup chain for Orange and HotSauce?

# [HotSauce, Taste, Object, Kernel, BasicObject]
# [Orange, Taste, Object, Kernel, BasicObject]
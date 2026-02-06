# September 26, 2025        Fixed Array

# A fixed-length array is an array that always has a fixed number of elements. Write a class that implements a fixed-length array, and provides the necessary methods to support the following code. The below code should output true 16 times. 

class FixedArray
  def initialize(size)
    @array = Array.new(size)
  end

  def [](index)
    array.fetch(index)
  end

  def []=(index, object)
    array.fetch(index)
    array[index] = object
  end

  def to_a
    array.clone
  end

  def to_s
    array.to_s
  end

  private
  attr_reader :array
end

fixed_array = FixedArray.new(5)
puts fixed_array[3] == nil
puts fixed_array.to_a == [nil] * 5

# The array should be initialized as an array of 'x' number of nils where 'x' is the argument passed in upon instantiation 

fixed_array[3] = 'a'
puts fixed_array[3] == 'a'
puts fixed_array.to_a == [nil, nil, nil, 'a', nil]

# We need a getter method [] and a setter method []=

fixed_array[1] = 'b'
puts fixed_array[1] == 'b'
puts fixed_array.to_a == [nil, 'b', nil, 'a', nil]

fixed_array[1] = 'c'
puts fixed_array[1] == 'c'
puts fixed_array.to_a == [nil, 'c', nil, 'a', nil]

fixed_array[4] = 'd'
puts fixed_array[4] == 'd'
puts fixed_array.to_a == [nil, 'c', nil, 'a', 'd']
puts fixed_array.to_s == '[nil, "c", nil, "a", "d"]'

# We need a custom to_s method and a custom to_a method

puts fixed_array[-1] == 'd'
puts fixed_array[-4] == 'c'

# We need to be able to work with negative indices 

begin
  fixed_array[6]
  puts false
rescue IndexError
  puts true
end

begin
  fixed_array[-7] = 3
  puts false
rescue IndexError
  puts true
end

begin
  fixed_array[7] = 3
  puts false
rescue IndexError
  puts true
end

# We need to raise an IndexError when an invalid index is used
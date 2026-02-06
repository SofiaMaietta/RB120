# September 22, 2025      Wish You Were Here

# On lines 42 and 43 of our code, we can see that grace and ada are located at the same coordinates. 
# So why does line 44 output false? Fix the code to produce the expected output.

class Person
  attr_reader :name
  attr_accessor :location

  def initialize(name)
    @name = name
  end

  def teleport_to(latitude, longitude)
    @location = GeoLocation.new(latitude, longitude)
  end
end

class GeoLocation
  attr_reader :latitude, :longitude

  def initialize(latitude, longitude)
    @latitude = latitude
    @longitude = longitude
  end

  def to_s
    "(#{latitude}, #{longitude})"
  end

  def ==(other)
    (latitude == other.latitude) &&
    (longitude == other.longitude)
  end
end

# Example

ada = Person.new('Ada')
ada.location = GeoLocation.new(53.477, -2.236)

grace = Person.new('Grace')
grace.location = GeoLocation.new(-33.89, 151.277)

ada.teleport_to(-33.89, 151.277)

puts ada.location                   # (-33.89, 151.277)
puts grace.location                 # (-33.89, 151.277)
puts ada.location == grace.location # expected: true
                                    # actual: false

# Line 44 outputs false because of how the `==` method works. The `location` instance variable returns a GeoLocation object. Therefore, we are using the BasicObject `==` method to check if the first GeoLocation object is the same object as the second object. Although both of these objects have the same values for their instance variables, the two objects themselves do not point to the same space in memory, meaning they are not the same object. This is why the `==` method invocation returns false.

# To fix this, we must implement our own custom `==` method in our custom GeoLocation class which will override the BasicObject `==` method and which compares the values of the `latitude` and `longitude` instance variables to check if they have the same value or not. 
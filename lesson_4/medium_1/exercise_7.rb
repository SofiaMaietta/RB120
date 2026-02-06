# September 11, 2025

# How could you change the method name below so that the method name is more clear and less repetitive?

class Light
  attr_accessor :brightness, :color

  def initialize(brightness, color)
    @brightness = brightness
    @color = color
  end

  def light_status
    "I have a brightness level of #{brightness} and a color of #{color}"
  end

end

# I would change the method name to just `status` because you're going to be calling the `status` method on a light object such as a lamp or a flashlight, so it would make more sense to call the method like so:

lamp.status
flashlight.status 
# September 22, 2025        Animal Kingdom

# The code below raises an exception. Examine the error message and alter the code so that it runs without error.

class Animal
  def initialize(diet, superpower)
    @diet = diet
    @superpower = superpower
  end

  def move
    puts "I'm moving!"
  end

  def superpower
    puts "I can #{@superpower}!"
  end
end

class Fish < Animal
  def move
    puts "I'm swimming!"
  end
end

class Bird < Animal
end

class FlightlessBird < Bird
  def initialize(diet, superpower)
    super
  end

  def move
    puts "I'm running!"
  end
end

class SongBird < Bird
  def initialize(diet, superpower, song)
    super(diet, superpower)
    @song = song
  end

  def move
    puts "I'm flying!"
  end
end

# Examples

unicornfish = Fish.new(:herbivore, 'breathe underwater')
penguin = FlightlessBird.new(:carnivore, 'drink sea water')
robin = SongBird.new(:omnivore, 'sing', 'chirp chirrr chirp chirp chirrrr')

# This code will raise an ArgumentError. This is because in the SongBird class initialize method, we are using super to send all three arguments up to the initialize method of the super class. However, the initialize method in the Animal superclass is defined to accept only two arguments.

# To fix this, we can change the body of the initialize method in SongBird so that we are only sending up two arguments to the parent class (the ones that match the arguments in the Animal class initialize method). Once we fix this, the code will run without error.
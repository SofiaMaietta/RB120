# Lecture: Inheritance

# Let's create a few more methods for our Dog class. Create a new class called Cat, which can do everything a dog can, except swim or fetch. Assume the methods do the exact same thing. Hint: don't just copy and paste all methods in Dog into Cat; try to come up with some class hierarchy.

class Pet
  def run
    puts 'running!'
  end

  def jump
    puts 'jumping!'
  end
end

class Dog < Pet
  def speak
   puts 'bark!'
  end

  def fetch
    puts 'fetching!'
  end

  def swim
    puts 'swimming!'
  end
end

class Cat < Pet
  def speak
    puts 'meow!'
  end
end

pete = Pet.new
kitty = Cat.new
dave = Dog.new

pete.run                # => "running!"
pete.speak              # => NoMethodError

kitty.run               # => "running!"
kitty.speak             # => "meow!"
kitty.fetch             # => NoMethodError

dave.speak              # => "bark!"
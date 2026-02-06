# August 29, 2025          Pet Shelter

class Pet 
  attr_reader :animal, :name
  def initialize(animal, name)
    @animal = animal 
    @name = name
  end 

  def to_s 
    "a #{animal} named #{name}"
  end
end 

class Owner 
  attr_reader :name, :list_of_pets
  def initialize(name)
    @name = name 
    @list_of_pets = []
  end

  def number_of_pets
    @list_of_pets.size 
  end 

  def add_pet(pet)
    @list_of_pets << pet
  end
end 

class Shelter 
  def initialize 
    @owners_and_pets = {}
  end 

  def adopt(owner, pet)
    owner.add_pet(pet)
    @owners_and_pets[owner.name] = owner if !@owners_and_pets[owner.name]
  end 

  def print_adoptions
    @owners_and_pets.each do |name, owner|
      puts "#{name} has adopted the following pets:"
      owner.list_of_pets.each do |pet| 
        puts pet
      end 
    end
  end 
end 

butterscotch = Pet.new('cat', 'Butterscotch')
pudding      = Pet.new('cat', 'Pudding')
darwin       = Pet.new('bearded dragon', 'Darwin')
kennedy      = Pet.new('dog', 'Kennedy')
sweetie      = Pet.new('parakeet', 'Sweetie Pie')
molly        = Pet.new('dog', 'Molly')
chester      = Pet.new('fish', 'Chester')

phanson = Owner.new('P Hanson')
bholmes = Owner.new('B Holmes')

shelter = Shelter.new
shelter.adopt(phanson, butterscotch)
shelter.adopt(phanson, pudding)
shelter.adopt(phanson, darwin)
shelter.adopt(bholmes, kennedy)
shelter.adopt(bholmes, sweetie)
shelter.adopt(bholmes, molly)
shelter.adopt(bholmes, chester)

shelter.print_adoptions

puts "#{phanson.name} has #{phanson.number_of_pets} adopted pets."
puts "#{bholmes.name} has #{bholmes.number_of_pets} adopted pets."

# Write the classes and methods that will be necessary to make this code run, and print the following output. The order of the output does not matter, so long as all of the information is presented.

# P Hanson has adopted the following pets:
# a cat named Butterscotch
# a cat named Pudding
# a bearded dragon named Darwin

# B Holmes has adopted the following pets:
# a dog named Molly
# a parakeet named Sweetie Pie
# a dog named Kennedy
# a fish named Chester

# P Hanson has 3 adopted pets.
# B Holmes has 4 adopted pets.
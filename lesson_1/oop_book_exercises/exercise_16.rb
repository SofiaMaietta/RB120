# Chapter: Inheritance 

# What is the problem with this code and how would you go about fixing it?

# bob = Person.new
# bob.hi

# NoMethodError: private method `hi' called for #<Person:0x007ff61dbb79f0>
# from (irb):8
# from /usr/local/rvm/rubies/ruby-2.0.0-rc2/bin/irb:16:in `<main>'

# The problem is that we are trying to call a private method on our object bob, which means the object bob cannot access this method. To fix this, we can move the hi method above the private method call in the class. 
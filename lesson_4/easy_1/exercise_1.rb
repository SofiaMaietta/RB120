# September 8, 2025

# Which of the following are objects in Ruby? If they are objects, how can you find out what class they belong to?

# true
# "hello"
# [1, 2, 3, "happy days"]
# 142

# All of the above are considered objects in Ruby. You can find out what class they belong to by calling the #class instance method on each object, like so:

p true.class
p "hello".class
p [1, 2, 3, "happy days"].class
p 142.class
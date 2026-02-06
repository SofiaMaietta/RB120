# Lecture: Inheritance 

# What is the method lookup path and how is it important?

# The method lookup path is the order in which Ruby goes through classes and modules searching for the current method that was called. When Ruby finds the method definition for the current method invocation, it will stop looking there. 

# LS Answer: 

# The method lookup path is the order in which Ruby will traverse the class hierarchy to look for methods to invoke. For example, say you have a Bulldog object called bud and you call: bud.swim. Ruby will first look for a method called swim in the Bulldog class, then traverse up the chain of super-classes; it will invoke the first method called swim and stop there.

# To see the method lookup path, we can use the .ancestors class method. This method returns an array, and all classes sub-class from Object.
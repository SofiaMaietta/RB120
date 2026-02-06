# September 9, 2025

# We have an Oracle class and a RoadTrip class that inherits from the Oracle class.

class Oracle
  def predict_the_future
    "You will " + choices.sample
  end

  def choices
    ["eat a nice lunch", "take a nap soon", "stay at work late"]
  end
end

class RoadTrip < Oracle
  def choices
    ["visit Vegas", "fly to Fiji", "romp in Rome"]
  end
end

# What is the result of the following:

trip = RoadTrip.new
trip.predict_the_future

# The result is one of these strings: 

# "You will visit Vegas"
# "You will fly to Fiji"
# "You will romp in Rome"

# This is because the predict_the_future method is called on a RoadTrip object, so when the choices method is invoked, the choices method from the subclass will be used - it overrides the method of the same name from the superclass. Ruby will start looking in the class on which the method was called (RoadTrip) before moving further up the inheritance hierarchy. Because it finds a choices method in RoadTrip, this is what is used. 
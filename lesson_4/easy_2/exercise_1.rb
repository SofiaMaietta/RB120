# September 9, 2025

class Oracle
  def predict_the_future
    "You will " + choices.sample
  end

  def choices
    ["eat a nice lunch", "take a nap soon", "stay at work late"]
  end
end

# What is the result of executing the following code:

oracle = Oracle.new
oracle.predict_the_future

# The result will be one of these strings, decided at random:

# "You will eat a nice lunch"
# "You will take a nap soon"
# "You will stay at work late"
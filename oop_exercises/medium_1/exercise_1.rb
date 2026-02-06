# August 30, 2025         Privacy

# Modify this class so both flip_switch and the setter method switch= are private methods. 

class Machine

  def start
    flip_switch(:on)
  end

  def stop
    flip_switch(:off)
  end

  private 

  attr_writer :switch

  def flip_switch(desired_state)
    self.switch = desired_state
  end
end

# When calling setter methods, you should always prepend them with self to indicate that you are calling a setter method and not trying to initialize a new local variable. Other than this, using self is optional, and it's typically not included.

# As of Ruby 2.7, it is now acceptable to call a private method with self. However, you should typically call private methods without self to make it clear that you're calling a private method.
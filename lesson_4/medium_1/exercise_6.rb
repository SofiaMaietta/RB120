# September 11, 2025

# If we have these two methods in the Computer class, what is the difference in the way the code works?

class Computer
  attr_accessor :template

  def create_template
    @template = "template 14231"
  end

  def show_template
    template
  end
end

class Computer
  attr_accessor :template

  def create_template
    @template = "template 14231"
  end

  def show_template
    self.template
  end
end

# There is no difference in the result of this code because calling template is the same as calling self.template. This is because the self actually isn't required in this situation. Because we are calling the getter method template, we do not need to include self in order for Ruby to know that we are trying to call the getter method. 

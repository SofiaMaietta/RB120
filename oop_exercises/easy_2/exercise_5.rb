# August 5, 2025        What Will This Do?

# What will the following code print?

class Something
  def initialize
    @data = 'Hello'
  end

  def dupdata # Instance Method
    @data + @data # => "HelloHello"
  end

  def self.dupdata # Class Method
    'ByeBye' # => "ByeBye"
  end
end

thing = Something.new

puts Something.dupdata # => "ByeBye"
puts thing.dupdata # => "HelloHello"
# September 23, 2025          Files

# You started writing a very basic class for handling files. However, when you begin to write some simple test code, you get a NameError. The error message complains of an uninitialized constant File::FORMAT.

# What is the problem and what are possible ways to fix it?

class File
  attr_accessor :name, :byte_content

  def initialize(name)
    @name = name
  end

  alias_method :read,  :byte_content
  alias_method :write, :byte_content=

  def copy(target_file_name)
    target_file = self.class.new(target_file_name)
    target_file.write(read)

    target_file
  end

  def to_s
    # "#{name}.#{FORMAT}"
    "#{name}.#{self.class::FORMAT}"
  end
end

class MarkdownFile < File
  FORMAT = :md
end

class VectorGraphicsFile < File
  FORMAT = :svg
end

class MP3File < File
  FORMAT = :mp3
end

# Test

blog_post = MarkdownFile.new('Adventures_in_OOP_Land')
blog_post.write('Content will be added soon!'.bytes)

copy_of_blog_post = blog_post.copy('Same_Adventures_in_OOP_Land')

puts copy_of_blog_post.is_a? MarkdownFile     # true
puts copy_of_blog_post.read == blog_post.read # true

puts blog_post

# There is an uninitialized constant error that is raised from this code. This is because of how Ruby searches for constants.

# When we invoke puts on lines 49, 50, and 52, our custom to_s method is automatically called. Inside the to_s method, we have a reference to the constant FORMAT. Ruby will first look for the initialization of this constant in the lexical scope. It does not find it in the to_s method, and so then it moves on to look in the surrounding scope, which is the File class. The constant is not initialized there either. Next, Ruby will look in the inheritance chain, and so will move from File to its parent class, Object, then Kernel, and then BasicObject. Because it does not find the constant initialized in any of these places, it throws an error saying the constant is uninitialized. 

# We can fix this by referencing the specfic class that our constant is initialized in (either MarkdownFile, VectorGraphicsFile, or MP3File). In order to tell Ruby where specifically to look, we can use self which will refer to the calling object, and invoke the class method on self which will return the calling object's class. This will be equivalent to calling either MarkdownFile::FORMAT, VectorGraphicsFile::FORMAT, or MP3File::FORMAT, which will tell Ruby exactly which class to search for the constant in. Once we make this change, our code runs without error.
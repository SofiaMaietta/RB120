# September 22, 2025        Community Library

# On the last line of our code, we intend to display information regarding the books currently checked in to our community library. Instead, an exception is raised. Determine what caused this error and fix the code so that the data is displayed as expected.

class Library
  attr_accessor :address, :phone, :books

  def initialize(address, phone)
    @address = address
    @phone = phone
    @books = []
  end

  def check_in(book)
    books.push(book)
  end
end

class Book
  attr_accessor :title, :author, :isbn

  def initialize(title, author, isbn)
    @title = title
    @author = author
    @isbn = isbn
  end

  def display_data
    puts "---------------"
    puts "Title: #{title}"
    puts "Author: #{author}"
    puts "ISBN: #{isbn}"
    puts "---------------"
  end
end

community_library = Library.new('123 Main St.', '555-232-5652')
learn_to_program = Book.new('Learn to Program', 'Chris Pine', '978-1934356364')
little_women = Book.new('Little Women', 'Louisa May Alcott', '978-1420951080')
wrinkle_in_time = Book.new('A Wrinkle in Time', 'Madeleine L\'Engle', '978-0312367541')

community_library.check_in(learn_to_program)
community_library.check_in(little_women)
community_library.check_in(wrinkle_in_time)

# Original Code:
# community_library.books.display_data

# Solution:
community_library.books.each { |book| book.display_data }

# The issue with this code is in the last line. The `books` getter method will return the value of the books instance variable, which is an Array object. 
# However, we then try to call the `display_data` instance method on this Array object. This is not possible, and will raise a NoMethodError, because this instance method was defined in the Book class, and therefore must be invoked on a Book object.

# To fix this, we can invoke `each` on `books` so that we iterate over each book. Then we will be able to successfully invoke the `display_data` instance method on each Book object, giving us the intended output.
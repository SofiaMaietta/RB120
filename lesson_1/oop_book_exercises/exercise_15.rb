# Chapter: Inheritance 

# Create a class 'Student' with attributes name and grade. Do NOT make the grade getter public, so joe.grade will raise an error. Create a better_grade_than? method, that you can call like so...

# puts "Well done!" if joe.better_grade_than?(bob)

class Student 

  def initialize(name, grade)
    @name = name 
    @grade = grade 
  end 

  def better_grade_than?(other_student)
    grade > other_student.grade
  end 

  protected
  
  def grade 
    @grade 
  end 
end 

joe = Student.new("joe", 90)
bob = Student.new("bob", 85)

puts "Well done!" if joe.better_grade_than?(bob) # => Well done!
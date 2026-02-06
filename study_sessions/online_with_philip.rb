# October 26, 2025

# Assessment:

# One hour duration
# Similar to 109 interview with a mix of things
# Code snippets to look at and analyze, along with conceptual explanations

# Write down examples and have them ready to go

# The code will be more complex than 109 and 119

# You don't need to do an extremely over-precise line by line breakdown of general code

# But be sure to be precise about 120 terms

# Code Spikes:
=begin

Inside a preschool there are children, teachers, class assistants, a principal, janitors, and cafeteria workers. Both teachers and assistants can help a student with schoolwork and watch them on the playground. All kids start confused. When they're helped with their schoolwork, they become not confused

A teacher teaches and an assistant helps kids with any bathroom emergencies. Kids themselves can learn and play. A teacher and principal can supervise a class. Only the principal has the ability to expel a kid. Janitors have the ability to clean. Cafeteria workers have the ability to serve food. Children, teachers, class assistants, principals, janitors and cafeteria workers all have the ability to eat lunch.

Nouns (Classes):

Child
Teacher
Class Assistant
Principal
Janitor
Cafeteria Worker
Preschool


Verbs (Methods):

Help with Homework
Watch Kids
Teach
Help with Bathroom
Learn
Play
Supervise
Expel
Clean
Serve Food
Eat

=end

module Supervisable
  def supervise
  end
end

class Preschool
  def initialize
    @attendees = []
  end

  def <<(attendee)
    @attendees << attendee
  end
end

class Person
  def eat_lunch
  end
end

class Caretaker < Person
  # kid must be a Kid object for the method to work
  # only Kid objects have defined the `understanding` setter method
  def help_schoolwork(kid)
    kid.understanding = "unconfused"
  end

  def watch_playground
  end
end

class Teacher < Caretaker
  include Supervisable
  def teach
  end
end

class Assistant < Caretaker
  def help_kids
  end
end

class Principal < Person
  include Supervisable
end

class Janitor < Person; end

class CafeteriaWorker < Person; end

class Kid < Person
  attr_accessor :understanding
  def initialize
    @understanding = "confused"
  end
end

=begin


               People
               /    \
      Caretaker       Principal
      /       \
Teacher         Assistant


=end
# August 31, 2025         OO Rock Paper Scissors

# RPS Game Logic:

# - the user makes a choice
# - the computer makes a choice
# - the winner is displayed

# The classical approach to object oriented programming is:

# 1. Write a textual description of the problem or exercise.
# 2. Extract the major nouns and verbs from the description.
# 3. Organize and associate the verbs with the nouns.
# 4. The nouns are the classes and the verbs are the behaviors or methods.

# In OO, we don't think about the game flow logic at all. It's all about organizing and modularizing the code into a cohesive structure - classes. After we come up with the initial class definitions, the final step is to orchestrate the flow of the program using objects instantiated from the classes.

# ----------------------------------------------------------------------------

# STEP 1: Textual Description

# Rock, Paper, Scissors is a two-player game where each player chooses
# one of three possible moves: rock, paper, or scissors. The chosen moves
# will then be compared to see who wins, according to the following rules:

# - rock beats scissors
# - scissors beats paper
# - paper beats rock

# If the players chose the same move, then it's a tie.

# ----------------------------------------------------------------------------

# STEP 2: Extract Nouns and Verbs

# Nouns: player, move, rule
# Verbs: choose, compare

# Note that we ignore "rock", "paper" or "scissors", since they are all variations on a move.

# ----------------------------------------------------------------------------

# STEP 3: Organizing the Verbs with Nouns

# Player
#  - choose
# Move
# Rule

# - compare

# ----------------------------------------------------------------------------

# STEP 4: Code Using Nouns as Classes and Verbs as Methods

# class Player
#   def initialize
#     # maybe a "name"? what about a "move"?
#   end

#   def choose

#   end
# end

# class Move
#   def initialize
#     # we need something to keep track of the choice; a move object can be "paper", "rock" or "scissors"
#   end
# end

# class Rule
#   def initialize
#     # not sure what the "state" of a rule object should be
#   end
# end

# # not sure where "compare" goes yet
# def compare(move1, move2)

# end

# Orchestration Engine

# Now we need an "engine" of some sort to orchestrate the objects. This is where the procedural program flow should be. Let's call the "engine" class RPSGame. We want an easy interface to kick things off, so perhaps to play the game, we just instantiate an object and call a method called play, like this:

# RPSGame.new.play

# class RPSGame
#   def initialize

#   end

#   def play

#   end
# end

# Based on this, what objects are required in the play method to facilitate the game?

# def play
#   display_welcome_message
#   human_choose_move
#   computer_choose_move
#   display_winner
#   display_goodbye_message
# end

# Let's make "human" and "computer" both objects of the Player class - now they both have access to the Player#choose method:

# class RPSGame
#   attr_accessor :human, :computer

#   def initialize
#     @human = Player.new
#     @computer = Player.new
#   end

#   def play
#     display_welcome_message
#     human.choose
#     computer.choose
#     display_winner
#     display_goodbye_message
#   end
# end

# Rock, Paper, Scissors, Lizard, Spock 

# Scissors: cuts paper
# Paper: covers rock
# Rock: crushes lizard
# Lizard: poisons Spock
# Spock: smashes scissors
# Scissors: decapitates lizard
# Lizard: eats paper
# Paper: disproves Spock
# Spock: vaporizes rock
# Rock: crushes scissors

# ----------------------------------------------------------------------------

# CODE:

class Move
  HUMAN_VALUES = ["rock", "paper", "scissors", "lizard", "spock"]
  R2D2_VALUES = ["paper"]
  HAL_VALUES = ["rock", "spock"]
  CHAPPIE_VALUES = ["scissors"]
  SONNY_VALUES = ["rock", "lizard", "lizard", "lizard", "lizard", "lizard"]
  NUMBER5_VALUES = ["rock", "rock", "rock", "rock", "paper", "paper", "spock"]

  def initialize(value)
    @value = value
  end

  def scissors?
    @value == "scissors"
  end

  def rock?
    @value == "rock"
  end

  def paper?
    @value == "paper"
  end

  def lizard? 
    @value == "lizard"
  end 

  def spock? 
    @value == "spock"
  end 

  def >(other_move)
    (rock? && other_move.scissors?) ||
      (paper? && other_move.rock?) ||
      (scissors? && other_move.paper?) || 
      (lizard? && other_move.spock?) || 
      (spock? && other_move.scissors?) ||
      (scissors? && other_move.lizard?) ||
      (lizard? && other_move.paper?) ||
      (paper? && other_move.spock?) ||
      (spock? && other_move.rock?) ||
      (rock? && other_move.lizard?)
  end

  def <(other_move)
    (rock? && other_move.paper?) ||
      (paper? && other_move.scissors?) ||
      (scissors? && other_move.rock?)|| 
      (spock? && other_move.lizard?) || 
      (scissors? && other_move.spock?) ||
      (lizard? && other_move.scissors?) ||
      (paper? && other_move.lizard?) ||
      (spock? && other_move.paper?) ||
      (rock? && other_move.spock?) ||
      (lizard? && other_move.rock?)
  end

  def to_s
    @value
  end
end

class Player
  attr_accessor :move, :name

  def initialize
    set_name
  end
end

class Human < Player
  def set_name
    n = ""
    loop do
      puts "What's your name?"
      n = gets.chomp
      break unless n.empty?
      puts "Sorry, must enter a value."
    end
    self.name = n
  end

  def choose
    choice = nil
    loop do
      puts "Please choose rock, paper, scissors, lizard, or spock:"
      choice = gets.chomp
      break if Move::HUMAN_VALUES.include?(choice)
      puts "Sorry, invalid choice."
    end
    self.move = Move.new(choice)
  end
end

class Computer < Player
  def set_name
    self.name = ["R2D2", "Hal", "Chappie", "Sonny", "Number 5"].sample
  end

  def choose
    self.move = case self.name 
    when "R2D2"
      Move.new(Move::R2D2_VALUES.sample)
    when "Hal"
      Move.new(Move::HAL_VALUES.sample)
    when "Chappie"
      Move.new(Move::CHAPPIE_VALUES.sample)
    when "Sonny"
      Move.new(Move::SONNY_VALUES.sample)
    when "Number 5"
      Move.new(Move::NUMBER5_VALUES.sample)
    end
  end
end

class RPSGame
  attr_accessor :human, :computer, :human_score, :computer_score, :moves_history

  def initialize
    @human = Human.new
    @computer = Computer.new
    @human_score = 0 
    @computer_score = 0
    @moves_history = {human => [], computer => []}
  end

  def whitespace 
    puts " "
  end 

  def display_welcome_message
    puts "Welcome to Rock, Paper, Scissors!"
  end

  def display_goodbye_message
    puts "Thanks for playing Rock, Paper, Scissors. Goodbye!"
  end

  def display_moves
    puts "#{human.name} chose #{human.move}."
    puts "#{computer.name} chose #{computer.move}."
  end

  def display_move_history
    moves_history.each do |player, moves| 
      puts "#{player.name}'s moves:"
      puts moves.map {|move| move.to_s}.join(', ')
      puts " "
    end
  end 

  def reset_moves_history
    @moves_history[human] = []
    @moves_history[computer] = []
  end 

  def display_winner
    if human.move > computer.move
      puts "#{human.name} won!"
    elsif human.move < computer.move
      puts "#{computer.name} won!"
    else
      puts "It's a tie!"
    end
  end

  def update_scores
     if human.move > computer.move
      self.human_score += 1 
    elsif human.move < computer.move
      self.computer_score += 1
    end
  end 

  def reset_scores 
    self.human_score = 0 
    self.computer_score = 0
  end 

  def display_scores
    puts "#{human.name}'s score is #{human_score}"
    puts "#{computer.name}'s score is #{computer_score}"
  end 

  def display_overall_winner
    if human_score > computer_score
      puts "#{human.name} is the overall winner!"
    else 
      puts "#{computer.name} is the overall winner!"
    end
  end 

  def play_again?
    answer = nil
    loop do
      puts "Would you like to play again? (y/n)"
      answer = gets.chomp
      break if ["y", "n"].include?(answer.downcase)
      puts "Sorry, must be y or n."
    end

    return false if answer.downcase == "n"
    return true if answer.downcase == "y"
  end

  def play
    display_welcome_message
    whitespace
    loop do
      human.choose
      computer.choose
      @moves_history[human] << human.move
      @moves_history[computer] << computer.move
      update_scores
      whitespace
      display_moves
      whitespace 
      display_winner
      whitespace
      display_scores
      whitespace
      if (human_score == 10 || computer_score == 10)
        display_overall_winner
        whitespace
        display_move_history
        if play_again?
          reset_scores 
          reset_moves_history
        else 
          break
        end
      end
    end
    display_goodbye_message
  end
end

RPSGame.new.play

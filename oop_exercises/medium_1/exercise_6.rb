# October 2, 2025        Number Guesser Part 1

# Create an object-oriented number guessing class for numbers in the range 1 to 100, with a limit of 7 guesses per game. Note that a game object should start a new game with a new number to guess with each call to #play.

class GuessingGame

  def play
    display_welcome_message
    loop do
      reset
      main_game
      if play_again?
        puts "Ok! Press Enter to start the next game..."
        gets
        clear
      else 
        break
      end
    end
    display_goodbye_message
  end

  private

  attr_accessor :player_guess, :number_of_guesses_used
  attr_reader :target_number

  MAX_NUMBER_OF_GUESSES = 7
  MIN_NUMBER = 1
  MAX_NUMBER = 100

  def initialize
    @number_of_guesses_used = 0
    @target_number = generate_target_number
    @player_guess = nil
  end

  def generate_target_number
    (1..100).to_a.sample
  end

  def display_guesses_remaining
    puts "You have #{MAX_NUMBER_OF_GUESSES - number_of_guesses_used} guesses remaining."
  end

  def display_target_number
    puts "The number was #{target_number}."
  end

  def valid_guess?(guess)
    (MIN_NUMBER..MAX_NUMBER).include?(guess.to_i)
  end

  def player_guesses
    guess = ""
    loop do
      puts "Enter a number between 1 and 100:"
      guess = gets.chomp
      break if valid_guess?(guess)
      puts "Invalid guess."
    end
    puts ""
    guess.to_i
  end

  def evaluate_guess(guess)
    if guess < target_number
      puts "Your guess is too low."
    elsif guess > target_number
      puts "Your guess is too high."
    else
      puts "You got it!"
    end
  end

  def player_wins?(guess)
    guess == target_number
  end

  def increment_guesses
    self.number_of_guesses_used += 1
  end

  def display_welcome_message
    puts "Let's play a guessing game!"
  end

  def display_goodbye_message
    puts "Thanks for playing. Goodbye!"
  end
  
  def reset
    @number_of_guesses_used = 0
    @target_number = generate_target_number
    @player_guess = nil
  end

  def clear
    system 'clear'
  end

  def play_again?
    puts "Do you want to play again?"
    answer = nil
    loop do
      answer = gets.chomp.downcase
      break if ["y", "n"].include?(answer)
      puts "Invalid answer. Please enter 'y' or 'n'."
    end
    answer == 'y'
  end

  def main_game
    loop do
      display_guesses_remaining
      evaluate_guess(self.player_guess = player_guesses)
      increment_guesses
      if player_wins?(player_guess)
        display_target_number
        break
      elsif number_of_guesses_used == MAX_NUMBER_OF_GUESSES
        display_target_number
        puts "You have no more guesses. You lost!"
        break
      end
    end
  end
end

game = GuessingGame.new
game.play

# game.play

# You have 7 guesses remaining.
# Enter a number between 1 and 100: 104
# Invalid guess. Enter a number between 1 and 100: 50
# Your guess is too low.

# You have 6 guesses remaining.
# Enter a number between 1 and 100: 75
# Your guess is too low.

# You have 5 guesses remaining.
# Enter a number between 1 and 100: 85
# Your guess is too high.

# You have 4 guesses remaining.
# Enter a number between 1 and 100: 0
# Invalid guess. Enter a number between 1 and 100: 80

# You have 3 guesses remaining.
# Enter a number between 1 and 100: 81
# That's the number!

# You won!

# game.play

# You have 7 guesses remaining.
# Enter a number between 1 and 100: 50
# Your guess is too high.

# You have 6 guesses remaining.
# Enter a number between 1 and 100: 25
# Your guess is too low.

# You have 5 guesses remaining.
# Enter a number between 1 and 100: 37
# Your guess is too high.

# You have 4 guesses remaining.
# Enter a number between 1 and 100: 31
# Your guess is too low.

# You have 3 guesses remaining.
# Enter a number between 1 and 100: 34
# Your guess is too high.

# You have 2 guesses remaining.
# Enter a number between 1 and 100: 32
# Your guess is too low.

# You have 1 guess remaining.
# Enter a number between 1 and 100: 32
# Your guess is too low.

# You have no more guesses. You lost!
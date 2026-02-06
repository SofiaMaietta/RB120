# October 3, 2025         Number Guesser Part 2

# In the previous exercise, you wrote a number guessing game that determines a secret number between 1 and 100, and gives the user 7 opportunities to guess the number.

# Update your solution to accept a low and high value when you create a GuessingGame object, and use those values to compute a secret number for the game. You should also change the number of guesses allowed so the user can always win if she uses a good strategy. You can compute the number of guesses with the formula below. Note that a game object should start a new game with a new number to guess with each call to #play.

# Math.log2(size_of_range).to_i + 1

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

  attr_accessor :player_guess, :number_of_guesses_used, :lower_bounds, :upper_bounds
  attr_reader :target_number, :size_of_range, :number_of_guesses

  def initialize(lower_bounds, upper_bounds)
    @lower_bounds = lower_bounds
    @upper_bounds = upper_bounds
    @number_of_guesses_used = 0
    @target_number = generate_target_number
    @player_guess = nil
    @size_of_range = upper_bounds - lower_bounds + 1
    @number_of_guesses =  Math.log2(size_of_range).to_i + 1
  end

  def generate_target_number
    rand(lower_bounds..upper_bounds)
  end

  def display_guesses_remaining
    puts "You have #{number_of_guesses - number_of_guesses_used} guesses remaining."
  end

  def display_target_number
    puts "The number was #{target_number}."
  end

  def valid_guess?(guess)
    (lower_bounds..upper_bounds).include?(guess.to_i)
  end

  def player_guesses
    guess = ""
    loop do
      puts "Enter a number between #{lower_bounds} and #{upper_bounds}:"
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
      elsif number_of_guesses_used == number_of_guesses
        display_target_number
        puts "You have no more guesses. You lost!"
        break
      end
    end
  end
end

game = GuessingGame.new(501, 1500)
game.play

# You have 10 guesses remaining.
# Enter a number between 501 and 1500: 104
# Invalid guess. Enter a number between 501 and 1500: 1000
# Your guess is too low.

# You have 9 guesses remaining.
# Enter a number between 501 and 1500: 1250
# Your guess is too low.

# You have 8 guesses remaining.
# Enter a number between 501 and 1500: 1375
# Your guess is too high.

# You have 7 guesses remaining.
# Enter a number between 501 and 1500: 80
# Invalid guess. Enter a number between 501 and 1500: 1312
# Your guess is too low.

# You have 6 guesses remaining.
# Enter a number between 501 and 1500: 1343
# Your guess is too low.

# You have 5 guesses remaining.
# Enter a number between 501 and 1500: 1359
# Your guess is too high.

# You have 4 guesses remaining.
# Enter a number between 501 and 1500: 1351
# Your guess is too low.

# You have 3 guesses remaining.
# Enter a number between 501 and 1500: 1355
# That's the number!

# You won!

# game.play
# You have 10 guesses remaining.
# Enter a number between 501 and 1500: 1000
# Your guess is too high.

# You have 9 guesses remaining.
# Enter a number between 501 and 1500: 750
# Your guess is too low.

# You have 8 guesses remaining.
# Enter a number between 501 and 1500: 875
# Your guess is too high.

# You have 7 guesses remaining.
# Enter a number between 501 and 1500: 812
# Your guess is too low.

# You have 6 guesses remaining.
# Enter a number between 501 and 1500: 843
# Your guess is too high.

# You have 5 guesses remaining.
# Enter a number between 501 and 1500: 820
# Your guess is too low.

# You have 4 guesses remaining.
# Enter a number between 501 and 1500: 830
# Your guess is too low.

# You have 3 guesses remaining.
# Enter a number between 501 and 1500: 835
# Your guess is too low.

# You have 2 guesses remaining.
# Enter a number between 501 and 1500: 836
# Your guess is too low.

# You have 1 guess remaining.
# Enter a number between 501 and 1500: 837
# Your guess is too low.

# You have no more guesses. You lost!



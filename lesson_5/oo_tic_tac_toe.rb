# September 12 - 20, 2025

# Steps:

# 1. Write a description of the problem
# and extract major nouns and verbs.
# 2. Organize the verbs into nouns and do a spike
# to explore the problem with temporary code.
# 3. Optional - when you have a better idea of the problem,
# model your thoughts into CRC cards.

# Description:

# Tic Tac Toe is a 2-player board game played on a 3x3 grid.
# Players take turns marking a square.
# The first player to mark 3 squares in a row wins
# (vertical, horizontal, or diagonal).

# Verbs and Nouns:

# Nouns: board, player, square, grid
# Verbs: play, mark

# Board
# Square
# Player
# - mark
# - play

# Spike:

# Let's make classes for each of our nouns.
# The player class will have mark and play methods.

# class Board
#   def initialize
#     # we need some way to model the 3x3 grid. "squares"?
#     # what data structure should we use?
#     # - array/hash of Square objects?
#     # - array/hash of strings or integers?
#   end
# end

# class Square
#   def initialize
#     # maybe a "status" to keep track of this square's mark?
#   end
# end

# class Player
#   def initialize
#     # maybe a "marker" to keep track of this player's symbol
# (ie, 'X' or 'O')
#   end

#   def mark

#   end
# end

# class TTTGame
#   def play
#     display_welcome_message
#     loop do
#       display_board
#       first_player_moves
#       break if someone_won? || board_full?

#       second_player_moves
#       break if someone_won? || board_full?
#     end
#     display_result
#     display_goodbye_message
#   end
# end

# # we'll kick off the game like this
# game = TTTGame.new
# game.play

# CODE:

class Board
  WINNING_LINES = [[1, 2, 3], [4, 5, 6], [7, 8, 9]] + # rows
                  [[1, 4, 7], [2, 5, 8], [3, 6, 9]] + # columns
                  [[1, 5, 9], [3, 5, 7]]              # diagonals

  def initialize
    @squares = {}
    reset
  end

  def []=(num, marker)
    @squares[num].marker = marker
  end

  def unmarked_keys
    @squares.keys.select { |key| @squares[key].unmarked? }
  end

  def full?
    unmarked_keys.empty?
  end

  def someone_won?
    !!winning_marker
  end

  def winning_marker
    WINNING_LINES.each do |line|
      squares = @squares.values_at(*line)
      if three_identical_markers?(squares)
        return squares.first.marker
      end
    end
    nil
  end

  def find_strategic_square(line, marker)
    squares_in_line = @squares.values_at(*line)
    if squares_in_line.count { |sq| sq.marker == marker } == 2
      empty_square = squares_in_line.find { |square| square.unmarked? }
      return @squares.key(empty_square) if empty_square
    end
    nil
  end

  def reset
    (1..9).each { |key| @squares[key] = Square.new }
  end

  # rubocop:disable Metrics/AbcSize
  def draw
    puts "     |     |"
    puts "  #{@squares[1]}  |  #{@squares[2]}  |  #{@squares[3]}"
    puts "     |     |"
    puts "-----+-----+-----"
    puts "     |     |"
    puts "  #{@squares[4]}  |  #{@squares[5]}  |  #{@squares[6]}"
    puts "     |     |"
    puts "-----+-----+-----"
    puts "     |     |"
    puts "  #{@squares[7]}  |  #{@squares[8]}  |  #{@squares[9]}"
    puts "     |     |"
  end
  # rubocop:enable Metrics/AbcSize

  private

  def three_identical_markers?(squares)
    markers = squares.select(&:marked?).collect(&:marker)
    return false if markers.size != 3
    markers.min == markers.max
  end
end

class Square
  INITIAL_MARKER = " "

  attr_accessor :marker

  def initialize(marker=INITIAL_MARKER)
    @marker = marker
  end

  def to_s
    @marker
  end

  def unmarked?
    marker == INITIAL_MARKER
  end

  def marked?
    marker != INITIAL_MARKER
  end
end

class Player
  attr_reader :name, :marker
  attr_accessor :score

  def initialize(name, marker)
    @name = name
    @marker = marker
    @score = 0
  end
end

class TTTGame

  COMPUTER_NAMES = ["Gandalf", "Frodo", "Samwise", "Aragorn", "Legolas"]
  WINS_NEEDED_FOR_MATCH = 3

  attr_reader :board, :human, :computer

  def initialize
    @board = Board.new
  end

  def play
    clear
    display_welcome_message
    setup_markers
    choose_who_goes_first
    main_game
    display_goodbye_message
  end

  private

  def main_game
    loop do
      individual_match
      break unless play_again?
      reset
      display_play_again_message
    end
  end

 def individual_match
    loop do
      board.reset
      @current_marker = @starting_player
      display_board
      player_move
      display_result
      update_score
      display_score

      if game_over?
        display_overall_winner
        break
      else
        puts "Press Enter to start the next round."
        gets
        clear
      end
    end
  end

  def choose_who_goes_first
    first = nil
    loop do
      puts "Who should go first? Enter 'y' for you or 'c' for computer."
      first = gets.chomp.downcase
      break if ['y', 'c'].include?(first)
      puts "Sorry, invalid answer."
    end
    clear
    @current_marker = (first == 'y' ? human.marker : computer.marker)
    @starting_player = @current_marker
  end

  def choose_marker
    human_marker = nil
    loop do
      puts "Please choose your marker: 'X' or 'O'"
      human_marker = gets.chomp.upcase
      break if ['X', 'O'].include?(human_marker)
      puts "Sorry, that's not a valid choice."
    end
    human_marker
  end

  def set_players_and_markers(human_marker)
    human_name = get_user_name
    computer_name = set_computer_name
    @human = Player.new(human_name, human_marker)
    computer_marker = human_marker == 'X' ? 'O' : 'X'
    @computer = Player.new(computer_name, computer_marker)
    # @current_marker = human.marker
    clear
  end

  def get_user_name
    human_name = nil
    loop do
      puts "What's your name?"
      human_name = gets.chomp.capitalize
      break unless human_name.empty?
      puts "Sorry, you must enter something."
    end
    human_name
  end

  def set_computer_name
    COMPUTER_NAMES.sample
  end

  def setup_markers
    set_players_and_markers(choose_marker)
  end 

  def player_move
    loop do
      current_player_moves
      break if board.someone_won? || board.full?
      clear_screen_and_display_board if human_turn?
    end
  end

  def display_welcome_message
    puts "Welcome to Tic Tac Toe!"
    puts ""
  end

  def display_goodbye_message
    puts "Thanks for playing Tic Tac Toe, #{human.name}! Goodbye!"
  end

  def clear_screen_and_display_board
    clear
    display_board
  end

  def human_turn?
    @current_marker == human.marker
  end

  def display_board
    puts "#{human.name} is an '#{human.marker}'. #{computer.name} is an '#{computer.marker}'."
    puts ""
    board.draw
    puts ""
  end

  def joinor(array)
    case array.size
    when 1
      array[0]
    when 2
      array.join(" or ")
    else 
      last_num = array.pop
      array.join(", ") + ", or #{last_num}"
    end
  end

  def human_moves
    puts "Choose a square: #{joinor(board.unmarked_keys)} "
    square = nil
    loop do
      square = gets.chomp.to_i
      break if board.unmarked_keys.include?(square)
      puts "Sorry, that's not a valid choice."
    end

    board[square] = human.marker
  end

  def computer_moves
    square = nil

    # Offense
    Board::WINNING_LINES.each do |line|
      square = board.find_strategic_square(line, computer.marker)
      break if square
    end

    # Defense
    if !square
      Board::WINNING_LINES.each do |line|
        square = board.find_strategic_square(line, human.marker)
        break if square
      end
    end

    # Pick random square if no strategic move
    square = board.unmarked_keys.sample if !square

    board[square] = computer.marker
  end

  def current_player_moves
    if human_turn?
      human_moves
      @current_marker = computer.marker
    else
      computer_moves
      @current_marker = human.marker
    end
  end

  def display_result
    clear_screen_and_display_board

    case board.winning_marker
    when human.marker
      puts "#{human.name} won this round!"
    when computer.marker
      puts "#{computer.name} won this round!"
    else
      puts "It's a tie!"
    end
  end

  def update_score
    case board.winning_marker
    when human.marker
      human.score += 1
    when computer.marker
      computer.score += 1
    end
  end

  def display_score
    puts "#{human.name}'s score is #{human.score} and #{computer.name}'s score is #{computer.score}."
  end

  def display_overall_winner
    if human.score == WINS_NEEDED_FOR_MATCH
      puts "#{human.name} is the overall winner!"
    elsif computer.score == WINS_NEEDED_FOR_MATCH
      puts "#{computer.name} is the overall winner!"
    end
  end

  def game_over?
    human.score == WINS_NEEDED_FOR_MATCH || computer.score == WINS_NEEDED_FOR_MATCH
  end

  def play_again?
    answer = nil
    loop do
      puts "Would you like to play again? (y/n)"
      answer = gets.chomp.downcase
      break if %w(y n).include? answer
      puts "Sorry, must be y or n"
    end

    answer == 'y'
  end

  def clear
    system "clear"
  end

  def reset
    board.reset
    human.score = 0
    computer.score = 0
    @current_marker = @starting_player
    clear
  end

  def display_play_again_message
    puts "Ok #{human.name}, let's play again!"
    puts ""
  end
end

game = TTTGame.new
game.play

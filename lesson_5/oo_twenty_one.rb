# September 21, 2025

# Goal: try to get as close to 21 as possible, without going over

# Setup: the dealer and the player are initially dealt 2 cards
# The player can see their 2 cards, but can only see one of the dealer's cards

# Card Values:
# The numbers 2 through 10 are worth their face value
# Jack, queen, and king are worth 10, and the ace can be worth 1 or 11
# The ace's value is determined each time a new card is drawn from the deck
# For example, if the hand contains a 2, an ace, and a 5,
# then the total value of the hand is 18
# The ace is worth 11 because the sum of the hand (2 + 11 + 5) doesn't exceed 21

# Player turn: the player goes first, and can decide to either "hit" or "stay"
# The player can continue to hit as many times as they want
# The turn is over when the player either busts or stays
# If the player busts, the game is over and the dealer won

# Dealer turn: when the player stays, it's the dealer's turn
# The dealer must hit until the total is at least 17
# If the dealer busts, then the player wins

# Comparing cards: when both the player and the dealer stay
# compare the total value of the cards and see who has the highest value

# Game Description:

# Twenty-One is a card game consisting of a dealer and a player
# The participants try to get as close to 21 as possible without going over.

# - Both participants are initially dealt 2 cards from a 52-card deck
# - The player takes the first turn, and can "hit" or "stay"
# - If the player busts, he loses. If he stays, it's the dealer's turn
# - The dealer must hit until his cards add up to at least 17
# - If he busts, the player wins.
# If both player and dealer stays, the highest total wins
# - If both totals are equal, then it's a tie, and nobody wins

# Nouns and Verbs:

# Nouns: card, player, dealer, participant, deck, game, total
# Verbs: deal, hit, stay, bust

# Player
# - hit
# - stay
# - busted?
# - total
# Dealer
# - hit
# - stay
# - busted?
# - total
# - deal (should this be here, or in Deck?)
# Participant
# Deck
# - deal (should this be here, or in Dealer?)
# Card
# Game
# - start

# CODE:

class Card
  SUITS = ['H', 'D', 'S', 'C']
  FACES = ['2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K', 'A']

  def initialize(suit, face)
    @suit = suit
    @face = face
  end

  def to_s
    "The #{face} of #{suit}"
  end

  def face
    case @face
    when 'J' then 'Jack'
    when 'Q' then 'Queen'
    when 'K' then 'King'
    when 'A' then 'Ace'
    else
      @face
    end
  end

  def suit
    case @suit
    when 'H' then 'Hearts'
    when 'D' then 'Diamonds'
    when 'S' then 'Spades'
    when 'C' then 'Clubs'
    end
  end

  def ace?
    face == 'Ace'
  end

  def king?
    face == 'King'
  end

  def queen?
    face == 'Queen'
  end

  def jack?
    face == 'Jack'
  end
end

class Deck
  attr_accessor :cards

  def initialize
    @cards = []
    Card::SUITS.each do |suit|
      Card::FACES.each do |face|
        @cards << Card.new(suit, face)
      end
    end

    scramble!
  end

  def scramble!
    cards.shuffle!
  end

  def deal_one
    cards.pop
  end
end

module Hand
  def show_hand
    puts "---- #{name}'s Hand ----"
    cards.each do |card|
      puts "=> #{card}"
    end
    puts "=> Total: #{total}"
    puts ""
  end

  def total
    total = 0
    cards.each do |card|
      if card.ace?
        total += 11
      elsif card.jack? || card.queen? || card.king?
        total += 10
      else
        total += card.face.to_i
      end
    end

    number_of_aces = cards.count { |card| card.ace? }

    number_of_aces.times do
      if total <= 21
        break
      else
        total -= 10
      end
    end

    total
  end

  def add_card(new_card)
    cards << new_card
  end

  def busted?
    total > 21
  end
end

class Participant
  include Hand

  attr_accessor :name, :cards

  def initialize
    @cards = []
    set_name
  end
end

class Player < Participant
  def set_name
    name = ""
    loop do
      puts "What's your name?"
      name = gets.chomp.capitalize
      break unless name.empty?
      puts "Sorry, must enter a name."
    end
    self.name = name
  end

  def show_flop
    show_hand
  end
end

class Dealer < Participant
  DEALER_NAMES = ["Galadriel", "Merry", "Pippin", "Treebeard"]

  def set_name
    self.name = DEALER_NAMES.sample
  end

  def show_flop
    puts "---- #{name}'s Hand ----"
    puts "#{cards.first}"
    puts " ?? "
    puts ""
  end
end

class TwentyOne
  attr_accessor :deck, :player, :dealer

  def initialize
    @deck = Deck.new
    @player = Player.new
    @dealer = Dealer.new
  end

  def reset
    self.deck = Deck.new
    player.cards = []
    dealer.cards = []
  end

  def deal_cards
    2.times do
      player.add_card(deck.deal_one)
      dealer.add_card(deck.deal_one)
    end
  end

  def show_flop
    player.show_flop
    dealer.show_flop
  end

  def player_turn
    puts "#{player.name}'s turn!"

    loop do
      puts "Do you want to hit or stay? Enter 'h' to hit or 's' to stay."
      choice = nil
      loop do
        choice = gets.chomp.downcase
        break if ['h', 's'].include?(choice)
        puts "Sorry, that's an invalid choice."
      end

      if choice == 's'
        puts "#{player.name} has chosen to stay."
        break
      elsif player.busted?
        break
      else
        player.add_card(deck.deal_one)
        puts "#{player.name} has chosen to hit."
        player.show_hand
        break if player.busted?
      end
    end
  end

  def dealer_turn
    puts "#{dealer.name}'s turn!"

    loop do
      if dealer.total >= 17 && !dealer.busted?
        puts "#{dealer.name} has chosen to stay."
        break
      elsif dealer.busted?
        break
      else
        dealer.add_card(deck.deal_one)
        puts "#{dealer.name} has chosen to hit."
      end
    end
  end

  def show_busted
    if player.busted?
      puts "#{player.name} has busted - #{dealer.name} wins!"
    elsif dealer.busted?
      puts "#{dealer.name} has busted - #{player.name} wins!"
    end
  end

  def show_cards
    player.show_hand
    dealer.show_hand
  end

  def show_result
    if player.total > dealer.total
      puts "#{player.name} wins!"
    elsif dealer.total > player.total
      puts "#{dealer.name} wins!"
    else
      puts "It's a tie!"
    end
  end

  def play_again?
    answer = ""
    loop do
      puts "Would you like to play again? (y/n)"
      answer = gets.chomp.downcase
      break if ['y', 'n'].include?(answer)
      puts "Sorry, invalid answer."
    end

    answer == 'y'
  end

  def start
    loop do
      system 'clear'
      deal_cards
      show_flop

      player_turn
      if player.busted?
        show_busted
        if play_again?
          reset
          next
        else
          break
        end
      end

      dealer_turn
      if dealer.busted?
        show_busted
        if play_again?
          reset
          next
        else
          break
        end
      end

      # both stayed
      show_cards
      show_result
      play_again? ? reset : break
    end

    puts "Thank you for playing Twenty-One. Goodbye!"
  end
end

game = TwentyOne.new
game.start

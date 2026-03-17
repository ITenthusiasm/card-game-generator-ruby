require_relative "Card"

class Deck
  def initialize(cards)
    # NOTE: Breaking `unless` off onto next line created a Syntax error.
    # If you want to use multiple lines, use `unless CONDITION BLOCK end`
    raise ArgumentError.new("`Deck`s must be initialized with an Array for `Card`s") unless cards.is_a?(Array) && cards.all?(Card)
    @cards = cards
  end

  def cards
    @cards.dup
  end

  def size
    @cards.length
  end

  def draw(card_number = 1)
    @cards.slice!(0, card_number)
  end

  def shuffle
    # Modern Fisher-Yates shuffle algorithm
    for i in (@cards.length - 1).step(1, -1)
      # Raw JS --> Ruby Translation: j = (rand() * (i + 1)).floor
      j = rand(i + 1)
      @cards[i], @cards[j] = @cards[j], @cards[i]
    end

    return nil
  end
end

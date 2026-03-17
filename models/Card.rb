class Card
  attr_reader :type, :value

  def initialize(type:, value:)
    raise ArgumentError.new("`type` must be a `Symbol`") unless type.is_a?(Symbol)
    raise ArgumentError.new("`value` must be a `String` or `Integer`") unless value.is_a?(String) || value.is_a?(Integer)

    @type = type
    @value = value
  end
end

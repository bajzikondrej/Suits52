function suit = suitOf(card)
%SUITOF Returns suit of card 1:4 
%   1 = Hearts, 2 = Diamonds, 3 = Clubs, 4 = Spades
    arguments
        card double {mustBeInteger, mustBeInRange(card, 1, 52)}
    end
    suit = ceil(card/13);
end
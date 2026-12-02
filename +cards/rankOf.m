function rank = rankOf(card)
%RANKOF Return rank of card 1:13
%   1 = Ace, 2:10 = numbers, 11 Jack, 12 Queen, 13 King 
    arguments 
        card double {mustBeInteger, mustBeInRange(card, 1, 52)}
    end
    rank = mod(card-1, 13) + 1;

end
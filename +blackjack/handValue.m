function value = handValue(hand)
%HANDVALUE Return total value of cards in hand accounts for A = 1 and A = 11
arguments
    hand (1,:) double {mustBeInteger}
end

import cards.rankOf

r = cards.rankOf(hand);     % vector of card ranks in hand
value = sum(min(r, 10));    % sum of values of cards in hand
    if any(r == 1) && value + 10 <= 21   
        value = value + 10;
    end
end



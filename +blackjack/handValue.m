function value = handValue(hand)
%HANDVALUE Return total value of cards in hand accounts for A = 1 and A = 11
import cards.rankOf
arguments 
    hand (1,:) double {mustBeInteger}
end
value = 0;
    for card = hand
        cardRank = rankOf(card);
        switch cardRank
            case 1
                if value + 11 > 21
                    value = value + 1;
                else
                    value = value + 11;
                end
            case {2,3,4,5,6,7,8,9,10}
                value = value + cardRank;
            case {11,12,13}
                value = value + 10;
            otherwise
                break;
        end
    end    
end
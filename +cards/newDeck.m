function deck = newDeck(numDeck)
%NEWDECK Return unshuffeld deck of 52 cards
%   deck = newDeck()    one deck - 52 cards
%   deck = newDeck(n)   n decks - n*52 cards
    arguments
        numDeck (1,1) double {mustBeInteger,mustBePositive} = 1
    end
    deck = repmat(1:1:52,1,numDeck);
end
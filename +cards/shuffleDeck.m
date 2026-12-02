function shuffled_deck = shuffleDeck(deck)
%SUFFLEDECK Returns shuffled deck
%   shuffle_deck(deck)  returns a random permutation of the deck
    arguments
        deck (1,:) double {mustBeInteger, mustBePositive}
    end

    shuffled_deck = deck(randperm(numel(deck)));
end

function path = cardImg(card)
%CARDIMG Returns file path to card image
%   path = cardImg(13)  ../assets/cards/KH.jpg
%   path = cardImg(0)   ../assets/cards/back.jpg
    arguments
        card (1,1) double {mustBeInteger, mustBeInRange(card, 0, 52)}
    end
    
    if card == 0
        path = assets.fullPath("cards", "back.png");
    else
        path = assets.fullPath("cards", "faces", cards.cardName(card) + ".png");
    end
end
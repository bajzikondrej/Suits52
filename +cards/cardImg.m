function path = cardImg(card)
%CARDIMG Returns file path to card image
%   path = cardImg(13)  ../assets/cards/KH.jpg
%   path = cardImg(0)   ../assets/cards/back.jpg
    arguments
        card {mustBeInteger,mustBeInRange(card, 0, 52)}
    end
    packageDir  = fileparts(mfilename('fullpath'));             % ../Suits52/+cards
    projectRoot = fileparts(packageDir);                        % ../Suits52/
    cardsDir    = fullfile(projectRoot, 'assets', 'cards');     % ../Suits52/assets/cards
  
    if card == 0
        fileName = "back";
    else
        fileName = cards.cardName(card);
    end

    path = fullfile(cardsDir, fileName + ".png");
end
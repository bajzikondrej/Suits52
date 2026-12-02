function name = cardName(card)
%CARDNAME Returns card file name in (rank)(suit) format
%   card = cardName(13,3)   KC
    arguments
        card double {mustBeInteger,mustBeInRange(card,1 , 52)}
    end
        rankNames = ["A","2","3","4","5","6","7","8","9","10","J","Q","K"];
        suitNames = ["H", "D", "C", "S"];

        r = cards.rankOf(card);
        s = cards.suitOf(card);
        
        name = rankNames(r) + suitNames(s);
end
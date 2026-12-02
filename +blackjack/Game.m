classdef Game < handle
    %BLACKJACK.GAME Handles rules and state of the blackjack game


    properties
        Shoe                (1,:) double = []           % remaining cards
        PlayerHand          (1,:) double = []           % cards in hand
        DealerHand          (1,:) double = []           % dealer cards
        Bankroll            (1,1) double = 1000         % current bank
        Bet                 (1,1) double = 0            % current bet
        Phase               (1,1) string = "betting"    % betting, playerTurn, dealerTurn, cameConclude
        NumDecks            (1,1) double = 6
    end

    methods
        function obj = Game(numDecks) % konstruktor blackjack.Game()
            if nargin > 0
                obj.NumDecks = numDecks;
            end
            obj.newShoe()
        end

        function newShoe(obj)
            import cards.*
            obj.Shoe = shuffleDeck(newDeck(obj.NumDecks));
        end

        function card = draw(obj)
            if numel(obj.Shoe) > 20     % reshuffle when low on cards
                obj.newShoe()
            end
            card = obj.Shoe(1); % draw top card
            obj.Shoe(1) = [];   % delete top card from shoe
        end

        function startRound(obj, bet)


            obj.Bet = bet;
            obj.PlayerHand = [obj.draw(), obj.draw()];
            obj.DealerHand = [obj.draw(), obj.draw()];
            obj.Phase = "playerTurn";
        end

        function hit(obj)
            obj.PlayerHand(end+1) = obj.draw();
            
        end
        
    end
end
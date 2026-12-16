classdef Game < handle
    %BLACKJACK.GAME Handles rules and state of the blackjack game


    properties
        Shoe                (1,:) double = []           % remaining cards
        PlayerHand          (1,:) double = []           % cards in hand
        DealerHand          (1,:) double = []           % dealer cards
        Bankroll            (1,1) double = 1000         % current bank
        Bet                 (1,1) double = 0            % current bet
        Phase               (1,1) string = "betting"    % betting, playerTurn, dealerTurn, gameConclude, settled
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
            if isempty(obj.Shoe)     % reshuffle when 0 cards in shoe
                obj.newShoe()
            end
            card = obj.Shoe(1); % draw top card
            obj.Shoe(1) = [];   % delete top card from shoe
        end

        function startRound(obj, bet)
            arguments
                obj
                bet (1,1) double {mustBePositive}
            end

            %pregame check
            if ismember(obj.Phase, ["playerTurn","dealerTurn","settled"])
                error("blackjack:Game:roundInProgress","Round is already in progress")
            end
            if bet > obj.Bankroll
                error("blackjack:Game:insufficientFunds","Not enough funds in bankroll")
            end

            %bet processing
            obj.Bet = bet;
            obj.Bankroll = obj.Bankroll - bet;

            %draw player and dealer hands
            obj.PlayerHand = [obj.draw(), obj.draw()];
            obj.DealerHand = [obj.draw(), obj.draw()];

            %check if natural blackjack
            if obj.isNatural()
                obj.settle("pWin")
            end
            obj.Phase = "playerTurn";

        end

        function hit(obj)
            if ismember(obj.Phase,["betting","dealerTurn","settled"])
                error("blackjack:Game:notPlayerTurn", "Its not players turn")
            end
            obj.PlayerHand(end+1) = obj.draw();
        end

        function stand(obj)
            if ismember(obj.Phase,["betting","dealerTurn","settled"])
                error("blackjack:Game:notPlayerTurn", "Its not players turn")
            end
            obj.Phase = "dealerTurn";
        end
        
        function bool = isNatural(obj)
            if obj.Phase == "betting" && handValue(obj.PlayerHand) == 21
                bool = true;
            end
        end

        function settle(obj, conclusion)            
            switch conclusion
                case "pBust"
                case "dBust"
                    obj.payout()
                case "pWin"
                    obj.payout()
                case "dWin"
                case "draw"
                    obj.Bankroll = obj.Bankroll + obj.Bet;
            end
            obj.Phase = "settled";
        end

        function payout(obj)
            obj.Bankroll = obj.Bankroll + obj.Bet * 2;
        end
        
    end
end
classdef Game < handle
    %BLACKJACK.GAME Handles rules and state of the blackjack game


    properties
        Shoe                (1,:) double = []           % remaining cards
        PlayerHand          (1,:) double = []           % cards in hand
        DealerHand          (1,:) double = []           % dealer cards
        Bankroll            (1,1) double = 1000         % current bank
        Bet                 (1,1) double = 0            % current bet
        Phase               (1,1) string = "betting"    % betting, playerTurn, dealerTurn, settled
        NumDecks            (1,1) double = 6
        GameConclusion      (1,1) string = "inProgress"       % pWon, pLost, draw, inProgress, pNatural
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
            if ismember(obj.Phase, ["playerTurn","dealerTurn"])
                error("blackjack:Game:roundInProgress","Round is already in progress")
            end
            if bet > obj.Bankroll
                error("blackjack:Game:insufficientFunds","Not enough funds in bankroll")
            end
            obj.GameConclusion = "inProgress";
            %bet processing
            obj.Phase = "betting";
            obj.Bet = bet;
            obj.Bankroll = obj.Bankroll - bet;

            %draw player and dealer hands
            obj.PlayerHand = [obj.draw(), obj.draw()];
            obj.DealerHand = [obj.draw(), obj.draw()];

            %check if natural blackjack
            if obj.isNatural(obj.PlayerHand)
                obj.settle("pNatural")
            else
                obj.Phase = "playerTurn";
            end

        end

        function hit(obj)
            if ~ismember(obj.Phase,"playerTurn")
                error("blackjack:Game:notPlayerTurn", "Its not players turn")
            end
            obj.PlayerHand(end+1) = obj.draw();
            if blackjack.handValue(obj.PlayerHand) > 21
                obj.settle("pBust")
            end
        end

        function stand(obj)
            if ~ismember(obj.Phase,"playerTurn")
                error("blackjack:Game:notPlayerTurn", "Its not players turn")
            end
            obj.Phase = "dealerTurn";
            while blackjack.handValue(obj.DealerHand) < 17
                obj.DealerHand(end+1) = obj.draw();
            end

            p = blackjack.handValue(obj.PlayerHand);
            d = blackjack.handValue(obj.DealerHand);

            if d > 21
                obj.settle("dBust")
            elseif obj.isNatural(obj.DealerHand)  
                obj.settle("dWin")
            elseif d > p
                obj.settle("dWin")
            elseif d == p
                obj.settle("draw")
            else
                obj.settle("pWin")
            end
        end

        function bool = isNatural(~, hand)
            arguments
                ~
                hand (1,:) double
            end
            bool = numel(hand) == 2 && blackjack.handValue(hand) == 21;
        end

        function settle(obj, conclusion)
            switch conclusion
                case "pNatural"             % blackjack pays 3:2
                    obj.payout(2.5)
                    obj.GameConclusion = "pNatural";
                case {"pWin","dBust"}       % win pays 1:1
                    obj.payout(2)
                    obj.GameConclusion = "pWon";
                case "draw"                 % bet returned
                    obj.payout(1)
                    obj.GameConclusion = "draw";
                case {"pBust","dWin"}       % bet dedcuted at start of round
                    obj.GameConclusion = "pLost";
                otherwise
                    error("blackjack:Game:badConclusion", "Unknown conclusion: %s", conclusion) %s is placeholder for conclusion
            end
            obj.Phase = "settled";
        end

        function payout(obj,mult)
            arguments
                obj
                mult (1,1) double = 2
            end

            obj.Bankroll = obj.Bankroll + obj.Bet * mult;
        end

    end
end
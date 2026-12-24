function [accuracy, averageReactionTime] = ...
    calculateResults(correctAnswers, reactionTimes)
% calculateResults calculates the player's performance statistics.
% Inputs:
% correctAnswers - Array containing correct and failed responses.
% reactionTimes - Array containing recorded reaction times in seconds.
% Outputs:
% accuracy - Percentage of correct responses.
% averageReactionTime - Average successful reaction time in seconds.

numRounds = length(correctAnswers);

accuracy = sum(correctAnswers) / numRounds * 100;

if sum(correctAnswers) > 0

    averageReactionTime = mean( ...
        reactionTimes(correctAnswers == 1));

else

    averageReactionTime = NaN;

end

end
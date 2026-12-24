function newLevel = adjustDifficulty(currentLevel, correctCount)
% adjustDifficulty adjusts the difficulty based on player performance.
% Inputs:
% currentLevel - Current difficulty level (1, 2 or 3).
% correctCount - Correct answers in the last five rounds.
% Output:
% newLevel - Updated difficulty level.

newLevel = currentLevel;

if correctCount >= 4 && currentLevel < 3

    newLevel = currentLevel + 1;

elseif correctCount <= 2 && currentLevel > 1

    newLevel = currentLevel - 1;

end

end
% NeuroPlay - Adaptive Interactive Learning Game
clc;
clear;

a = arduino('/dev/tty.usbserial-0001', 'Nano3');

%% HARDWARE INITIALIZATION

lightPin = 'A6';
soundPin = 'A2';
buttonPin = 'D6';
ledPin = 'D4';
buzzerPin = 'D5';

configurePin(a, buttonPin, 'DigitalInput');
configurePin(a, ledPin, 'DigitalOutput');
configurePin(a, buzzerPin, 'DigitalOutput');

writeDigitalPin(a, ledPin, 0);
writeDigitalPin(a, buzzerPin, 0);

%% SENSOR CALIBRATION VALUES

lightThreshold = 1.871945;
upperThreshold = 1.10;

%% GAME INITIALIZATION

numRounds = 15;
currentLevel = 1;
timeLimits = [5 3 2];
difficultyNames = {'Easy', 'Medium', 'Hard'};
score = 0;

reactionTimes = NaN(1, numRounds);
correctAnswers = zeros(1, numRounds);
levelHistory = zeros(1, numRounds);

%% GAME INTERFACE

figure('Name', 'NeuroPlay', ...
    'NumberTitle', 'off', ...
    'Color', 'white', ...
    'Position', [200 200 900 500]);

axis([0 1 0 1]);
axis off;

% Game title
text(0.5, 0.95, 'NEUROPLAY', ...
    'FontSize', 34, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center', ...
    'Color', [0.1 0.1 0.2]);

% Round counter
roundText = text(0.15, 0.78, 'Round: 0/15', ...
    'FontSize', 18, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');

% Score counter
scoreText = text(0.5, 0.78, 'Score: 0', ...
    'FontSize', 18, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');

% Difficulty indicator
levelText = text(0.85, 0.78, 'Level: Easy', ...
    'FontSize', 18, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');

% Main game instructions
actionText = text(0.5, 0.48, ...
    'PRESS THE BUTTON TO START', ...
    'FontSize', 30, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center', ...
    'Color', 'black');

% Additional information
infoText = text(0.5, 0.20, ...
    'Use the Grove sensors to complete each challenge.', ...
    'FontSize', 16, ...
    'HorizontalAlignment', 'center', ...
    'Color', [0.4 0.4 0.4]);

drawnow;

%% START GAME

disp('================================');
disp('       WELCOME TO NEUROPLAY');
disp('================================');

disp('Press the button to start the game.');

% Wait for the player to press the button
while readDigitalPin(a, buttonPin) == 0
    pause(0.05);
end

% Wait for the player to release the button
while readDigitalPin(a, buttonPin) == 1
    pause(0.05);
end

disp('Game starting!');

set(actionText, ...
    'String', 'GET READY...', ...
    'Color', [0.4 0.4 0.4]);

drawnow;

pause(2);

%% MAIN GAME LOOP

for roundNumber = 1:numRounds

    % Determine time limit based on difficulty
    timeLimit = timeLimits(currentLevel);

    % Record the current difficulty
    levelHistory(roundNumber) = currentLevel;

    % Update the graphical scoreboard
    set(roundText, 'String', ...
        sprintf('Round: %d/%d', roundNumber, numRounds));

    set(scoreText, 'String', ...
        sprintf('Score: %d', score));

    set(levelText, 'String', ...
        sprintf('Level: %s', difficultyNames{currentLevel}));

    set(infoText, 'String', ...
        sprintf('Time allowed: %.1f seconds', timeLimit));

    % Display information in the Command Window
    fprintf('\nRound %d of %d\n', roundNumber, numRounds);
    fprintf('Difficulty level: %d\n', currentLevel);
    fprintf('Time allowed: %.1f seconds\n', timeLimit);

    % Randomly select a challenge
    challenge = randi(2);

    correct = 0;

    % Display the challenge
    if challenge == 1

        % Ensure the light sensor is uncovered
        while readVoltage(a, lightPin) < lightThreshold

            disp('Please uncover the light sensor.');

            set(actionText, ...
                'String', 'UNCOVER THE SENSOR', ...
                'Color', [0.4 0.4 0.4]);

            drawnow;

            pause(0.5);

        end

        disp('Cover the light sensor!');

        set(actionText, ...
            'String', 'COVER THE LIGHT SENSOR!', ...
            'Color', 'blue');

    else

        disp('Clap your hands!');

        set(actionText, ...
            'String', 'CLAP YOUR HANDS!', ...
            'Color', [1 0.5 0]);

    end

    % Update the interface before starting the timer
    drawnow;

    roundTimer = tic;

    % Wait for the player's response
    while toc(roundTimer) < timeLimit && correct == 0

        % Read the appropriate sensor
        if challenge == 1

            voltage = readVoltage(a, lightPin);

        else

            voltage = readVoltage(a, soundPin);

        end

        % Use the user-defined detection function
        correct = detectResponse(challenge, voltage, ...
            lightThreshold, upperThreshold);

        elapsedTime = toc(roundTimer);

        if correct == 1 && elapsedTime <= timeLimit

            reactionTimes(roundNumber) = elapsedTime;

            if challenge == 2

                fprintf('Detected voltage: %.5f V\n', voltage);

            end

        elseif elapsedTime > timeLimit

            correct = 0;

        end

    end

    %% PLAYER FEEDBACK

    if correct == 1

        score = score + 10;
        correctAnswers(roundNumber) = 1;

        disp('Correct!');

        fprintf('Reaction time: %.2f seconds\n', ...
            reactionTimes(roundNumber));

        % Display successful response
        set(actionText, ...
            'String', 'CORRECT!', ...
            'Color', [0 0.6 0]);

        set(infoText, 'String', ...
            sprintf('Reaction time: %.2f seconds', ...
            reactionTimes(roundNumber)));

        % Update the score
        set(scoreText, 'String', ...
            sprintf('Score: %d', score));

        drawnow;

        % Activate LED
        writeDigitalPin(a, ledPin, 1);
        pause(0.5);
        writeDigitalPin(a, ledPin, 0);

    else

        disp('Time is up!');

        % Display failed response
        set(actionText, ...
            'String', 'TIME IS UP!', ...
            'Color', 'red');

        set(infoText, 'String', ...
            'No points awarded for this round.');

        drawnow;

        % Activate buzzer
        writeDigitalPin(a, buzzerPin, 1);
        pause(0.5);
        writeDigitalPin(a, buzzerPin, 0);

    end

    fprintf('Current score: %d\n', score);

    pause(0.5);

    %% ADAPTIVE DIFFICULTY

    difficultyMessage = 'Prepare for the next challenge.';

    % Evaluate performance after every five rounds
    if mod(roundNumber, 5) == 0 && roundNumber < numRounds

        correctCount = sum(correctAnswers(roundNumber-4:roundNumber));

        previousLevel = currentLevel;

        % Use the user-defined difficulty function
        currentLevel = adjustDifficulty(currentLevel, correctCount);

        fprintf('Correct answers in last five rounds: %d/5\n', ...
            correctCount);

        if currentLevel > previousLevel

            disp('Difficulty increased!');
            difficultyMessage = 'Difficulty increased!';

        elseif currentLevel < previousLevel

            disp('Difficulty decreased!');
            difficultyMessage = 'Difficulty decreased!';

        else

            disp('Difficulty maintained.');
            difficultyMessage = 'Difficulty maintained.';

        end

        fprintf('New difficulty level: %d\n', currentLevel);

    end

    %% PREPARE FOR NEXT ROUND

    if roundNumber < numRounds

        set(actionText, ...
            'String', 'GET READY...', ...
            'Color', [0.4 0.4 0.4]);

        set(levelText, 'String', ...
            sprintf('Level: %s', difficultyNames{currentLevel}));

        set(infoText, 'String', difficultyMessage);

        drawnow;

        pause(2);

    end
end

%% FINAL RESULTS

% Use the user-defined results function
[accuracy, averageReactionTime] = ...
    calculateResults(correctAnswers, reactionTimes);

highestLevel = max(levelHistory);

fprintf('\n================================\n');
disp('          GAME COMPLETED');
disp('================================');

fprintf('Final score: %d / %d\n', score, numRounds * 10);

fprintf('Correct answers: %d / %d\n', ...
    sum(correctAnswers), numRounds);

fprintf('Accuracy: %.2f%%\n', accuracy);

fprintf('Highest difficulty reached: %d\n', highestLevel);

if sum(correctAnswers) > 0

    fprintf('Average reaction time: %.2f seconds\n', ...
        averageReactionTime);

    finalMessage = sprintf( ...
        'Accuracy: %.2f%%\nAverage reaction time: %.2f s', ...
        accuracy, averageReactionTime);

else

    disp('No successful reaction times recorded.');

    finalMessage = sprintf( ...
        'Accuracy: %.2f%%\nNo successful reaction times.', ...
        accuracy);

end

%% FINAL GAME SCREEN

set(actionText, ...
    'String', 'GAME COMPLETED!', ...
    'Color', [0 0.6 0]);

set(scoreText, 'String', ...
    sprintf('Score: %d/%d', score, numRounds * 10));

set(levelText, 'String', ...
    sprintf('Best: %s', difficultyNames{highestLevel}));

set(infoText, 'String', finalMessage);

drawnow;

%% PERFORMANCE GRAPHS

rounds = 1:numRounds;

% Determine the time allowed for each round
allowedTimes = timeLimits(levelHistory);

% Calculate the cumulative score
scoreHistory = cumsum(correctAnswers) * 10;

%% GRAPH 1 - REACTION TIME

figure;

plot(rounds, reactionTimes, 'bo-', 'LineWidth', 1.5);

hold on;

plot(rounds, allowedTimes, 'r--', 'LineWidth', 1.5);

xlabel('Round Number');
ylabel('Time (s)');
title('NeuroPlay - Player Reaction Time');

legend('Reaction Time', 'Time Allowed');

xticks(1:numRounds);
ylim([0 6]);

grid on;

%% GRAPH 2 - DIFFICULTY PROGRESSION

figure;

stairs(rounds, levelHistory, 'b', 'LineWidth', 2);

xlabel('Round Number');
ylabel('Difficulty Level');
title('NeuroPlay - Adaptive Difficulty Progression');

xticks(1:numRounds);
yticks([1 2 3]);
yticklabels({'Easy', 'Medium', 'Hard'});

ylim([0.5 3.5]);

grid on;

%% GRAPH 3 - SCORE PROGRESSION

figure;

plot(rounds, scoreHistory, 'go-', 'LineWidth', 1.5);

xlabel('Round Number');
ylabel('Cumulative Score (points)');
title('NeuroPlay - Score Progression');

xticks(1:numRounds);
ylim([0 numRounds * 10]);

grid on;

%% SAVE EXPERIMENTAL DATA

save('NeuroPlaySession1.mat', ...
    'reactionTimes', 'correctAnswers', ...
    'levelHistory', 'allowedTimes', ...
    'scoreHistory', 'score', ...
    'accuracy', 'averageReactionTime', ...
    'lightThreshold', 'upperThreshold');
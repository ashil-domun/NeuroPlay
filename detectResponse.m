function correct = detectResponse(challenge, voltage, ...
    lightThreshold, upperThreshold)
% detectResponse determines whether a player's response is correct.
% Inputs:
% challenge - Challenge type (1 for light, 2 for sound).
% voltage - Measured sensor voltage in volts.
% lightThreshold - Light sensor detection threshold.
% upperThreshold - Sound sensor detection threshold.
% Output:
% correct - 1 for a correct response, 0 otherwise.

correct = 0;

if challenge == 1

    if voltage < lightThreshold
        correct = 1;
    end

elseif challenge == 2

    if voltage > upperThreshold
        correct = 1;
    end

end

end
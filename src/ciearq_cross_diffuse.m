function [outputHigh, outputLow] = ciearq_cross_diffuse(high, low, sequence, mode)
%CIEARQ_CROSS_DIFFUSE Apply or invert the pixel-value cross-iteration stage.
%   [OUTHIGH, OUTLOW] = CIEARQ_CROSS_DIFFUSE(HIGH, LOW, SEQUENCE, MODE)
%   implements Algorithm 1 of the paper modulo 16. HIGH and LOW are M-by-N-by-3
%   nibble arrays. MODE is "encrypt" or "decrypt".
%
%   The first half of SEQUENCE drives the high stream and the second half
%   drives the low stream. Vector order follows MATLAB's column-major layout.

    if ~isequal(size(high), size(low)) || ndims(high) ~= 3 || size(high, 3) ~= 3
        error("ciearq:InvalidDiffusionInput", "high and low must be equally sized M-by-N-by-3 arrays.");
    end
    if any(high(:) > 15) || any(low(:) > 15)
        error("ciearq:InvalidDiffusionInput", "high and low values must be in [0, 15].");
    end

    mode = validatestring(mode, {'encrypt', 'decrypt'});
    streamLength = numel(high);
    if ~isvector(sequence) || numel(sequence) ~= 2 * streamLength || any(sequence < 0) || any(sequence > 15)
        error("ciearq:InvalidDiffusionSequence", "sequence must contain 2 * numel(high) values in [0, 15].");
    end

    highVector = double(high(:).');
    lowVector = double(low(:).');
    sequence = double(sequence(:).');
    highSequence = sequence(1:streamLength);
    lowSequence = sequence(streamLength + 1:end);

    if strcmp(mode, "encrypt")
        outputHighVector = zeros(1, streamLength);
        outputHighVector(1) = mod(highVector(end) + lowVector(1) + highSequence(1), 16);
        outputHighVector(2:end) = mod(highVector(1:end - 1) + lowVector(2:end) + highSequence(2:end), 16);

        outputLowVector = zeros(1, streamLength);
        outputLowVector(1) = mod(lowVector(end) + outputHighVector(1) + lowSequence(1), 16);
        outputLowVector(2:end) = mod(lowVector(1:end - 1) + outputHighVector(2:end) + lowSequence(2:end), 16);
    else
        outputLowVector = zeros(1, streamLength);
        outputLowVector(end) = mod(lowVector(1) - highVector(1) - lowSequence(1), 16);
        outputLowVector(1:end - 1) = mod(lowVector(2:end) - highVector(2:end) - lowSequence(2:end), 16);

        outputHighVector = zeros(1, streamLength);
        outputHighVector(end) = mod(highVector(1) - outputLowVector(1) - highSequence(1), 16);
        outputHighVector(1:end - 1) = mod(highVector(2:end) - outputLowVector(2:end) - highSequence(2:end), 16);
    end

    outputHigh = reshape(uint8(outputHighVector), size(high));
    outputLow = reshape(uint8(outputLowVector), size(low));
end

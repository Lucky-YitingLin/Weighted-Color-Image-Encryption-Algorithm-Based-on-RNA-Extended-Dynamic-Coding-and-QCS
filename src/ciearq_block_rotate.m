function output = ciearq_block_rotate(input, rotationSequence, inverse)
%CIEARQ_BLOCK_ROTATE Rotate every 4-by-4-by-4 block around three axes.
%   OUTPUT = CIEARQ_BLOCK_ROTATE(INPUT, ROTATIONSEQUENCE, INVERSE) applies
%   zero to three quarter-turns around x, y, and z in that order. The sequence
%   has three values per block. Set INVERSE to true to reverse z, y, and x
%   rotations with their complementary quarter-turn counts.
%
%   The axis transforms preserve the original MATLAB implementation's array
%   orientation and are intentionally kept explicit for auditability.

    [height, width, depth] = size(input);
    if depth ~= 12 || mod(height, 4) ~= 0 || mod(width, 4) ~= 0
        error("ciearq:InvalidBlockInput", "input must have size M-by-N-by-12 with M and N divisible by 4.");
    end

    blockCount = 3 * height * width / 16;
    if ~isvector(rotationSequence) || numel(rotationSequence) ~= 3 * blockCount || ...
            any(rotationSequence < 0) || any(rotationSequence > 3) || any(rotationSequence ~= floor(rotationSequence))
        error("ciearq:InvalidRotationSequence", "rotationSequence must contain three values in [0, 3] per block.");
    end

    output = input;
    if inverse
        axisOrder = [3, 2, 1];
    else
        axisOrder = [1, 2, 3];
    end

    for axis = axisOrder
        blockIndex = 0;
        sequenceOffset = (axis - 1) * blockCount;
        for plane = 1:4:12
            for row = 1:4:height
                for column = 1:4:width
                    blockIndex = blockIndex + 1;
                    turns = rotationSequence(sequenceOffset + blockIndex);
                    if inverse
                        turns = mod(4 - turns, 4);
                    end
                    block = output(row:row + 3, column:column + 3, plane:plane + 3);
                    output(row:row + 3, column:column + 3, plane:plane + 3) = ...
                        local_rotate_block(block, axis, turns);
                end
            end
        end
    end
end

function rotated = local_rotate_block(block, axis, turns)
% Rotate one cubic block by repeated quarter turns around the selected axis.
    rotated = block;
    for turn = 1:turns
        next = zeros(size(rotated), "like", rotated);
        for layer = 1:4
            switch axis
                case 1
                    next(layer, :, :) = rot90(rotated(:, :, layer), 3);
                case 2
                    next(:, layer, :) = fliplr(rotated(:, :, layer));
                case 3
                    next(:, :, layer) = rot90(rotated(:, :, layer));
            end
        end
        rotated = next;
    end
end

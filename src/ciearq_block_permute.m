function output = ciearq_block_permute(input, swapSequence, inverse)
%CIEARQ_BLOCK_PERMUTE Permute 4-by-4-by-4 high-bit-plane blocks.
%   OUTPUT = CIEARQ_BLOCK_PERMUTE(INPUT, SWAPSEQUENCE, INVERSE) applies the
%   paper's sequential swap permutation to an M-by-N-by-12 bit-plane array.
%   SWAPSEQUENCE contains one-based block indices. Set INVERSE to true to
%   apply the exact swaps in reverse order for decryption.
%
%   The block origin order is bit-depth, row, then column, matching MATLAB's
%   column-major plane layout and the original implementation.

    [height, width, depth] = size(input);
    if depth ~= 12 || mod(height, 4) ~= 0 || mod(width, 4) ~= 0
        error("ciearq:InvalidBlockInput", "input must have size M-by-N-by-12 with M and N divisible by 4.");
    end

    blockCount = 3 * height * width / 16;
    if ~isvector(swapSequence) || numel(swapSequence) ~= blockCount || ...
            any(swapSequence < 1) || any(swapSequence > blockCount) || any(swapSequence ~= floor(swapSequence))
        error("ciearq:InvalidPermutation", "swapSequence must contain valid one-based block indices.");
    end

    origins = zeros(3, blockCount);
    index = 0;
    for plane = 1:4:12
        for row = 1:4:height
            for column = 1:4:width
                index = index + 1;
                origins(:, index) = [row; column; plane];
            end
        end
    end

    if inverse
        indices = blockCount:-1:1;
    else
        indices = 1:blockCount;
    end
    for index = indices
        target = swapSequence(index);
        temporary = origins(:, index);
        origins(:, index) = origins(:, target);
        origins(:, target) = temporary;
    end

    output = zeros(size(input), "like", input);
    index = 0;
    for plane = 1:4:12
        for row = 1:4:height
            for column = 1:4:width
                index = index + 1;
                source = origins(:, index);
                output(row:row + 3, column:column + 3, plane:plane + 3) = ...
                    input(source(1):source(1) + 3, source(2):source(2) + 3, source(3):source(3) + 3);
            end
        end
    end
end

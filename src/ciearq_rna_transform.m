function output = ciearq_rna_transform(input, parameters, mode)
%CIEARQ_RNA_TRANSFORM Apply or invert RNA extended dynamic coding diffusion.
%   OUTPUT = CIEARQ_RNA_TRANSFORM(INPUT, PARAMETERS, MODE) processes an
%   M-by-N-by-12 high-bit-plane array with the algorithm in Section 3.2.2.
%   PARAMETERS contains the fourth through sixth quantum Logistic-map sets;
%   MODE is "encrypt" or "decrypt".
%
%   The transform uses all 384 complementary RNA coding rules, the published
%   addition/subtraction/XOR tables, iterative four-layer diffusion, and the
%   row-dependent RNA shift. Decryption uses table inverses rather than
%   assuming that every operation is self-inverse.

    if ndims(input) ~= 3 || size(input, 3) ~= 12 || any(input(:) > 1)
        error("ciearq:InvalidRnaInput", "input must be an M-by-N-by-12 binary array.");
    end
    if numel(parameters) ~= 3
        error("ciearq:InvalidRnaParameters", "parameters must contain the fourth through sixth parameter sets.");
    end
    mode = validatestring(mode, {'encrypt', 'decrypt'});

    [height, width, ~] = size(input);
    symbolCount = 4 * height * width;
    coding = local_rna_tables();
    octalValues = local_pack_triplets(uint8(input));

    ruleSequence = ciearq_sequence(parameters, 2, 2 * symbolCount, 384, true);
    encodingRules = ruleSequence(1:symbolCount);
    decodingRules = ruleSequence(symbolCount + 1:end);
    maskValues = reshape(uint8(ciearq_sequence(parameters, 3, height * width, 8, false)), height, width);
    operationIds = reshape(uint8(ciearq_sequence(parameters, 1, symbolCount, 3, false)), height, width, 4);

    if strcmp(mode, "encrypt")
        plaintextSymbols = local_encode(octalValues, encodingRules, coding);
        maskSymbols = local_encode(maskValues, encodingRules(1:height * width), coding);

        diffused = zeros(height, width, 4, "uint8");
        diffused(:, :, 1) = local_apply_operation( ...
            plaintextSymbols(:, :, 1), maskSymbols, operationIds(:, :, 1), coding);
        for layer = 2:4
            diffused(:, :, layer) = local_apply_operation( ...
                diffused(:, :, layer - 1), plaintextSymbols(:, :, layer), operationIds(:, :, layer), coding);
        end

        shifted = local_shift_forward(diffused, encodingRules, coding);
        outputValues = local_decode(shifted, decodingRules, coding);
    else
        ciphertextSymbols = local_encode(octalValues, decodingRules, coding);
        unshifted = local_shift_reverse(ciphertextSymbols, encodingRules, coding);
        maskSymbols = local_encode(maskValues, encodingRules(1:height * width), coding);

        outputSymbols = zeros(height, width, 4, "uint8");
        outputSymbols(:, :, 1) = local_recover_left_operand( ...
            unshifted(:, :, 1), maskSymbols, operationIds(:, :, 1), coding);
        for layer = 2:4
            outputSymbols(:, :, layer) = local_recover_right_operand( ...
                unshifted(:, :, layer - 1), unshifted(:, :, layer), operationIds(:, :, layer), coding);
        end

        outputValues = local_decode(outputSymbols, encodingRules, coding);
    end

    output = local_unpack_triplets(outputValues);
end

function values = local_pack_triplets(bitPlanes)
% Pack each consecutive group of three little-endian bit planes into 0..7.
    [height, width, ~] = size(bitPlanes);
    values = zeros(height, width, 4, "uint8");
    for group = 1:4
        planes = (group - 1) * 3 + (1:3);
        values(:, :, group) = bitPlanes(:, :, planes(1)) ...
            + 2 * bitPlanes(:, :, planes(2)) + 4 * bitPlanes(:, :, planes(3));
    end
end

function bitPlanes = local_unpack_triplets(values)
% Expand four 0..7 planes into twelve little-endian binary planes.
    [height, width, ~] = size(values);
    bitPlanes = zeros(height, width, 12, "uint8");
    for group = 1:4
        planes = (group - 1) * 3 + (1:3);
        bitPlanes(:, :, planes(1)) = bitget(values(:, :, group), 1);
        bitPlanes(:, :, planes(2)) = bitget(values(:, :, group), 2);
        bitPlanes(:, :, planes(3)) = bitget(values(:, :, group), 3);
    end
end

function symbols = local_encode(values, ruleIndices, coding)
% Map numeric octal values to RNA base indices using the selected rules.
    locations = sub2ind([8, 384], double(values(:)) + 1, double(ruleIndices(:)));
    symbols = reshape(coding.valueToBase(locations), size(values));
end

function values = local_decode(symbols, ruleIndices, coding)
% Map RNA base indices back to numeric octal values using the selected rules.
    locations = sub2ind([8, 384], double(symbols(:)), double(ruleIndices(:)));
    values = reshape(coding.rules(locations), size(symbols));
end

function result = local_apply_operation(left, right, operationIds, coding)
% Apply the published RNA operation table selected at every matrix position.
    result = zeros(size(left), "uint8");
    for operation = 0:2
        positions = operationIds == operation;
        operationTable = coding.operations(:, :, operation + 1);
        locations = sub2ind([8, 8], double(left(positions)), double(right(positions)));
        result(positions) = operationTable(locations);
    end
end

function right = local_recover_right_operand(left, result, operationIds, coding)
% Recover right from result = operation(left, right) for each RNA operation.
    right = zeros(size(left), "uint8");
    for operation = 0:2
        positions = operationIds == operation;
        inverseTable = coding.inverseRight(:, :, operation + 1);
        locations = sub2ind([8, 8], double(left(positions)), double(result(positions)));
        right(positions) = inverseTable(locations);
    end
end

function left = local_recover_left_operand(result, right, operationIds, coding)
% Recover left from result = operation(left, right) for the first diffusion layer.
    left = zeros(size(result), "uint8");
    for operation = 0:2
        positions = operationIds == operation;
        inverseTable = coding.inverseLeft(:, :, operation + 1);
        locations = sub2ind([8, 8], double(result(positions)), double(right(positions)));
        left(positions) = inverseTable(locations);
    end
end

function shifted = local_shift_forward(symbols, encodingRules, coding)
% Shift each row right using the prior row's final RNA base as the amount.
    [height, width, layers] = size(symbols);
    shifted = symbols;
    for layer = 1:layers
        offset = (layer - 1) * height * width;
        for row = 1:height
            previousRow = mod(row - 2, height) + 1;
            ruleIndex = offset + previousRow * width;
            shiftAmount = coding.rules(shifted(previousRow, width, layer), encodingRules(ruleIndex));
            shifted(row, :, layer) = circshift(shifted(row, :, layer), [0, double(shiftAmount)]);
        end
    end
end

function unshifted = local_shift_reverse(symbols, encodingRules, coding)
% Undo forward shifts from bottom to top so each control base is still valid.
    [height, width, layers] = size(symbols);
    unshifted = symbols;
    for layer = 1:layers
        offset = (layer - 1) * height * width;
        for row = height:-1:2
            ruleIndex = offset + (row - 1) * width;
            shiftAmount = coding.rules(unshifted(row - 1, width, layer), encodingRules(ruleIndex));
            unshifted(row, :, layer) = circshift(unshifted(row, :, layer), [0, -double(shiftAmount)]);
        end
        ruleIndex = offset + height * width;
        shiftAmount = coding.rules(unshifted(height, width, layer), encodingRules(ruleIndex));
        unshifted(1, :, layer) = circshift(unshifted(1, :, layer), [0, -double(shiftAmount)]);
    end
end

function coding = local_rna_tables()
% Build and cache coding and inverse-operation lookup tables from Section 2.2.
    persistent cached;
    if ~isempty(cached)
        coding = cached;
        return;
    end

    permutations = perms(0:7).';
    complementary = permutations(1, :) + permutations(8, :) == 7 ...
        & permutations(2, :) + permutations(7, :) == 7 ...
        & permutations(3, :) + permutations(6, :) == 7 ...
        & permutations(4, :) + permutations(5, :) == 7;
    rules = uint8(permutations(:, complementary));
    if size(rules, 2) ~= 384
        error("ciearq:InvalidRnaRules", "Failed to construct the 384 complementary RNA rules.");
    end

    valueToBase = zeros(8, 384, "uint8");
    for rule = 1:384
        valueToBase(double(rules(:, rule)) + 1, rule) = uint8(1:8);
    end

    addition = uint8([ ...
        8 1 2 3 4 5 6 7; 1 2 3 4 5 6 7 8; 2 3 4 5 6 7 8 1; 3 4 5 6 7 8 1 2; ...
        4 5 6 7 8 1 2 3; 5 6 7 8 1 2 3 4; 6 7 8 1 2 3 4 5; 7 8 1 2 3 4 5 6]);
    subtraction = uint8([ ...
        2 3 4 5 6 7 8 1; 1 2 3 4 5 6 7 8; 8 1 2 3 4 5 6 7; 7 8 1 2 3 4 5 6; ...
        6 7 8 1 2 3 4 5; 5 6 7 8 1 2 3 4; 4 5 6 7 8 1 2 3; 3 4 5 6 7 8 1 2]);
    xorTable = uint8([ ...
        6 5 8 7 2 1 4 3; 5 6 7 8 1 2 3 4; 8 7 6 5 4 3 2 1; 7 8 5 6 3 4 1 2; ...
        2 1 4 3 6 5 8 7; 1 2 3 4 5 6 7 8; 4 3 2 1 8 7 6 5; 3 4 1 2 7 8 5 6]);
    operations = cat(3, addition, subtraction, xorTable);

    inverseRight = zeros(8, 8, 3, "uint8");
    inverseLeft = zeros(8, 8, 3, "uint8");
    for operation = 1:3
        for left = 1:8
            for right = 1:8
                result = operations(left, right, operation);
                inverseRight(left, result, operation) = right;
                inverseLeft(result, right, operation) = left;
            end
        end
    end

    cached = struct("rules", rules, "valueToBase", valueToBase, ...
        "operations", operations, "inverseRight", inverseRight, "inverseLeft", inverseLeft);
    coding = cached;
end

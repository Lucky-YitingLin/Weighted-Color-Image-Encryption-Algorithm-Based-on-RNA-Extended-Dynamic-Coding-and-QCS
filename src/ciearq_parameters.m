function parameters = ciearq_parameters(keyHex)
%CIEARQ_PARAMETERS Derive eight quantum Logistic-map parameter sets.
%   PARAMETERS = CIEARQ_PARAMETERS(KEYHEX) implements Equation (3) of the
%   paper. KEYHEX is a 64-character SHA-256 hexadecimal digest. The result is
%   an 1-by-8 struct array with x, y, z, r, and beta fields.
%
%   The base values match the original research implementation: x'=0.5,
%   y'=0.07, z'=0.09, r'=3.99, and beta'=6.

    keyHex = ciearq_validate_key(keyHex);
    % Parse one hexadecimal character at a time; hex2dec on the full digest
    % would interpret all 64 characters as one integer and overflow.
    hexNibbles = uint8(sscanf(keyHex, "%1x").');
    bytes = uint8(16) * hexNibbles(1:2:end) + hexNibbles(2:2:end);

    parameters = repmat(struct("x", 0, "y", 0, "z", 0, "r", 0, "beta", 0), 1, 8);
    for index = 1:8
        parameters(index).x = 0.5 + local_xor5(bytes(index:index + 4)) / 10000;
        parameters(index).y = 0.07 + local_xor5(bytes(index + 8:index + 12)) / 10000;
        parameters(index).z = 0.09 + local_xor5(bytes(index + 16:index + 20)) / 10000;
        parameters(index).r = 3.99 + local_xor5(bytes([index + 4, index + 9, index + 14, index + 19, index + 24])) / 100000;
        parameters(index).beta = 6 + local_xor5(bytes([index, index + 6, index + 12, index + 18, index + 24])) / 100000;
    end
end

function value = local_xor5(values)
% Fold five digest bytes with bitwise XOR, as specified by Equation (3).
    value = values(1);
    for index = 2:5
        value = bitxor(value, values(index));
    end
    value = double(value);
end

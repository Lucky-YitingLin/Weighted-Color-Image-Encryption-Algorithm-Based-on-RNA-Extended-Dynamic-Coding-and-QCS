function [ciphertext, keyHex] = ciearq_encrypt(plaintext)
%CIEARQ_ENCRYPT Encrypt an RGB image with the CIEA-RQ research algorithm.
%   [CIPHERTEXT, KEYHEX] = CIEARQ_ENCRYPT(PLAINTEXT) accepts a uint8 RGB
%   image whose height and width are divisible by four. It derives KEYHEX
%   from the SHA-256 digest of PLAINTEXT, then returns the uint8 ciphertext.
%
%   The returned key is required for decryption and must be retained or sent
%   using a separate secure channel. This function implements the paper's
%   high-/low-bit-plane workflow and is intended for research reproduction.

    ciearq_validate_image(plaintext, "plaintext");

    [height, width, ~] = size(plaintext);
    keyHex = ciearq_key_from_image(plaintext);
    parameters = ciearq_parameters(keyHex);

    [highPlanes, lowPlanes] = ciearq_split_bitplanes(plaintext);

    blockCount = 3 * height * width / 16;
    permutation = ciearq_sequence(parameters, 1, blockCount, blockCount, true);
    highPlanes = ciearq_block_permute(highPlanes, permutation, false);

    rotations = ciearq_sequence(parameters, 2, 3 * blockCount, 4, false);
    highPlanes = ciearq_block_rotate(highPlanes, rotations, false);

    inversion = ciearq_sequence(parameters, 3, 12 * height * width, 2, false);
    highPlanes = ciearq_apply_bit_inversion(highPlanes, inversion);

    highPlanes = ciearq_rna_transform(highPlanes, parameters(4:6), "encrypt");

    highNibbles = ciearq_compose_nibbles(highPlanes);
    lowNibbles = ciearq_compose_nibbles(lowPlanes);

    lowMask = ciearq_sequence(parameters, 7, 3 * height * width, 16, false);
    lowNibbles = ciearq_apply_low_xor(lowNibbles, lowMask);

    diffusion = ciearq_sequence(parameters, 8, 6 * height * width, 16, false);
    [encryptedHigh, encryptedLow] = ciearq_cross_diffuse( ...
        highNibbles, lowNibbles, diffusion, "encrypt");

    ciphertext = uint8(encryptedHigh) * 16 + uint8(encryptedLow);
end

function output = ciearq_apply_bit_inversion(input, sequence)
% Apply Equation (6) after flattening planes in MATLAB column-major order.
    mask = reshape(uint8(sequence), size(input));
    output = uint8(input);
    output(mask == 0) = 1 - output(mask == 0);
end

function output = ciearq_apply_low_xor(input, sequence)
% XOR each low nibble with the S7-derived sequence.
    output = bitxor(uint8(input), reshape(uint8(sequence), size(input)));
end

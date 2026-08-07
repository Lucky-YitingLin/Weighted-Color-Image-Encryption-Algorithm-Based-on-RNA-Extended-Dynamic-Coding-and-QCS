function plaintext = ciearq_decrypt(ciphertext, keyHex)
%CIEARQ_DECRYPT Recover an RGB image encrypted by CIEARQ_ENCRYPT.
%   PLAINTEXT = CIEARQ_DECRYPT(CIPHERTEXT, KEYHEX) reverses every CIEA-RQ
%   stage in reverse order. CIPHERTEXT must be a uint8 RGB image with both
%   spatial dimensions divisible by four; KEYHEX is the 64-hex-character key
%   returned by CIEARQ_ENCRYPT.
%
%   The decryption API deliberately accepts the key explicitly. A key derived
%   from the original plaintext cannot be recovered from ciphertext alone.

    ciearq_validate_image(ciphertext, "ciphertext");
    keyHex = ciearq_validate_key(keyHex);

    [height, width, ~] = size(ciphertext);
    parameters = ciearq_parameters(keyHex);

    encryptedHigh = bitshift(bitand(ciphertext, uint8(240)), -4);
    encryptedLow = bitand(ciphertext, uint8(15));

    diffusion = ciearq_sequence(parameters, 8, 6 * height * width, 16, false);
    [highNibbles, lowNibbles] = ciearq_cross_diffuse( ...
        encryptedHigh, encryptedLow, diffusion, "decrypt");

    lowMask = ciearq_sequence(parameters, 7, 3 * height * width, 16, false);
    lowNibbles = bitxor(uint8(lowNibbles), reshape(uint8(lowMask), size(lowNibbles)));

    highPlanes = ciearq_expand_nibbles(highNibbles);
    lowPlanes = ciearq_expand_nibbles(lowNibbles);

    highPlanes = ciearq_rna_transform(highPlanes, parameters(4:6), "decrypt");

    inversion = ciearq_sequence(parameters, 3, 12 * height * width, 2, false);
    inversionMask = reshape(uint8(inversion), size(highPlanes));
    highPlanes(inversionMask == 0) = 1 - highPlanes(inversionMask == 0);

    blockCount = 3 * height * width / 16;
    rotations = ciearq_sequence(parameters, 2, 3 * blockCount, 4, false);
    highPlanes = ciearq_block_rotate(highPlanes, rotations, true);

    permutation = ciearq_sequence(parameters, 1, blockCount, blockCount, true);
    highPlanes = ciearq_block_permute(highPlanes, permutation, true);

    plaintext = ciearq_merge_bitplanes(highPlanes, lowPlanes);
end

function nibbles = ciearq_compose_nibbles(bitPlanes)
%CIEARQ_COMPOSE_NIBBLES Combine four binary planes per RGB channel.
%   NIBBLES = CIEARQ_COMPOSE_NIBBLES(BITPLANES) maps an M-by-N-by-12 binary
%   plane array to an M-by-N-by-3 uint8 array with values in [0, 15].

    if ndims(bitPlanes) ~= 3 || size(bitPlanes, 3) ~= 12
        error("ciearq:InvalidBitPlanes", "bitPlanes must be an M-by-N-by-12 array.");
    end

    [height, width, ~] = size(bitPlanes);
    nibbles = zeros(height, width, 3, "uint8");
    for channel = 1:3
        planes = (channel - 1) * 4 + (1:4);
        nibbles(:, :, channel) = uint8(bitPlanes(:, :, planes(1))) ...
            + 2 * uint8(bitPlanes(:, :, planes(2))) ...
            + 4 * uint8(bitPlanes(:, :, planes(3))) ...
            + 8 * uint8(bitPlanes(:, :, planes(4)));
    end
end

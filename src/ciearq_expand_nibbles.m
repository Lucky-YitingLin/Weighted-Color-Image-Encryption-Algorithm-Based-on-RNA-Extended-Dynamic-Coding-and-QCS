function bitPlanes = ciearq_expand_nibbles(nibbles)
%CIEARQ_EXPAND_NIBBLES Decompose three RGB nibble planes into twelve bits.
%   BITPLANES = CIEARQ_EXPAND_NIBBLES(NIBBLES) returns an M-by-N-by-12 uint8
%   binary array in the layout used by CIEARQ_COMPOSE_NIBBLES.

    if ~isa(nibbles, "uint8") || ndims(nibbles) ~= 3 || size(nibbles, 3) ~= 3 || any(nibbles(:) > 15)
        error("ciearq:InvalidNibbles", "nibbles must be an M-by-N-by-3 uint8 array with values in [0, 15].");
    end

    [height, width, ~] = size(nibbles);
    bitPlanes = zeros(height, width, 12, "uint8");
    for channel = 1:3
        planes = (channel - 1) * 4 + (1:4);
        for bit = 1:4
            bitPlanes(:, :, planes(bit)) = bitget(nibbles(:, :, channel), bit);
        end
    end
end

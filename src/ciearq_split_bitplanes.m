function [highPlanes, lowPlanes] = ciearq_split_bitplanes(image)
%CIEARQ_SPLIT_BITPLANES Separate an RGB image into high and low bit planes.
%   [HIGHPLANES, LOWPLANES] = CIEARQ_SPLIT_BITPLANES(IMAGE) returns two
%   M-by-N-by-12 uint8 arrays. Planes 1:4, 5:8, and 9:12 correspond to the
%   red, green, and blue channels respectively; each group is least-to-most
%   significant within its four-bit nibble.

    ciearq_validate_image(image, "image");
    [height, width, ~] = size(image);
    highPlanes = zeros(height, width, 12, "uint8");
    lowPlanes = zeros(height, width, 12, "uint8");

    for channel = 1:3
        planeRange = (channel - 1) * 4 + (1:4);
        for bit = 1:4
            lowPlanes(:, :, planeRange(bit)) = bitget(image(:, :, channel), bit);
            highPlanes(:, :, planeRange(bit)) = bitget(image(:, :, channel), bit + 4);
        end
    end
end

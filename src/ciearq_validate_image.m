function ciearq_validate_image(image, argumentName)
%CIEARQ_VALIDATE_IMAGE Validate the image domain supported by CIEA-RQ.
%   CIEARQ_VALIDATE_IMAGE(IMAGE, ARGUMENTNAME) raises an informative error
%   unless IMAGE is a uint8 M-by-N-by-3 RGB array and M and N are divisible
%   by four. The block-scrambling stage has a fixed 4-by-4-by-4 block size.

    if nargin < 2
        argumentName = "image";
    end

    if ~isa(image, "uint8")
        error("ciearq:InvalidImageType", "%s must be a uint8 image.", argumentName);
    end

    if ndims(image) ~= 3 || size(image, 3) ~= 3
        error("ciearq:InvalidImageChannels", "%s must be an M-by-N-by-3 RGB array.", argumentName);
    end

    [height, width, ~] = size(image);
    if height < 4 || width < 4 || mod(height, 4) ~= 0 || mod(width, 4) ~= 0
        error("ciearq:InvalidImageSize", ...
            "%s height and width must be at least 4 and divisible by 4.", argumentName);
    end
end

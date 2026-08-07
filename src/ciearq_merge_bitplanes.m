function image = ciearq_merge_bitplanes(highPlanes, lowPlanes)
%CIEARQ_MERGE_BITPLANES Reassemble twelve high and low planes into RGB bytes.
%   IMAGE = CIEARQ_MERGE_BITPLANES(HIGHPLANES, LOWPLANES) is the exact inverse
%   of CIEARQ_SPLIT_BITPLANES for M-by-N-by-12 binary uint8 arrays.

    highNibbles = ciearq_compose_nibbles(highPlanes);
    lowNibbles = ciearq_compose_nibbles(lowPlanes);
    image = uint8(highNibbles) * 16 + uint8(lowNibbles);
end

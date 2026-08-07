function keyHex = ciearq_validate_key(keyHex)
%CIEARQ_VALIDATE_KEY Normalize and validate a CIEA-RQ SHA-256 key string.
%   KEYHEX = CIEARQ_VALIDATE_KEY(KEYHEX) accepts a char vector or scalar
%   string containing exactly 64 hexadecimal characters and returns a
%   lowercase char vector. The strict format prevents silent key mismatch.

    if isstring(keyHex)
        if ~isscalar(keyHex)
            error("ciearq:InvalidKey", "keyHex must be a scalar string or char vector.");
        end
        keyHex = char(keyHex);
    end

    if ~ischar(keyHex) || ~isequal(size(keyHex), [1, 64]) || ...
            any(~isstrprop(keyHex, "xdigit"))
        error("ciearq:InvalidKey", "keyHex must contain exactly 64 hexadecimal characters.");
    end

    keyHex = lower(keyHex);
end

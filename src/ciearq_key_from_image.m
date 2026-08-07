function keyHex = ciearq_key_from_image(image)
%CIEARQ_KEY_FROM_IMAGE Derive the paper's SHA-256 hexadecimal key material.
%   KEYHEX = CIEARQ_KEY_FROM_IMAGE(IMAGE) hashes IMAGE's uint8 pixel bytes in
%   MATLAB column-major order and returns a lowercase 64-character SHA-256
%   digest. CIEARQ_ENCRYPT uses this value to derive chaotic-map parameters.
%
%   This image-dependent key derivation is part of the published scheme. The
%   caller must preserve KEYHEX because the decryption receiver needs it.

    ciearq_validate_image(image, "image");

    digest = java.security.MessageDigest.getInstance("SHA-256");
    digest.update(image(:));
    digestBytes = typecast(digest.digest, "uint8");
    keyHex = lower(reshape(dec2hex(digestBytes, 2).', 1, []));
end

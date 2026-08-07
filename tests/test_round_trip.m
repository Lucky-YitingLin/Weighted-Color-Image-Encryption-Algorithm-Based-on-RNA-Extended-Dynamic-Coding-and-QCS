%TEST_ROUND_TRIP Verify CIEA-RQ reversibility and public input validation.
%   This deterministic script avoids external image files. It checks exact
%   recovery, deterministic encryption for identical input, and the documented
%   validation errors for unsupported dimensions and malformed key material.

projectRoot = fileparts(fileparts(mfilename("fullpath")));
addpath(genpath(fullfile(projectRoot, "src")));

[rows, columns] = ndgrid(uint8(0:7), uint8(0:11));
plaintext = cat(3, ...
    uint8(mod(17 * rows + 29 * columns, 256)), ...
    uint8(mod(11 * rows + 37 * columns + 3, 256)), ...
    uint8(mod(53 * rows + 7 * columns + 9, 256)));

[ciphertext, keyHex] = ciearq_encrypt(plaintext);
recovered = ciearq_decrypt(ciphertext, keyHex);
assert(isequal(recovered, plaintext), "Round-trip plaintext recovery must be exact.");

[repeatCiphertext, repeatKey] = ciearq_encrypt(plaintext);
assert(isequal(ciphertext, repeatCiphertext), "Encryption must be deterministic for identical input.");
assert(strcmp(keyHex, repeatKey), "Key derivation must be deterministic for identical input.");

local_assert_error(@() ciearq_encrypt(plaintext(1:7, :, :)), "ciearq:InvalidImageSize");
local_assert_error(@() ciearq_decrypt(ciphertext, "not-a-valid-key"), "ciearq:InvalidKey");

fprintf("CIEA-RQ round-trip test passed.\n");

function local_assert_error(action, expectedIdentifier)
% Assert that a validation action fails with the documented error identifier.
    try
        action();
    catch exception
        assert(strcmp(exception.identifier, expectedIdentifier), ...
            "Expected error %s but received %s.", expectedIdentifier, exception.identifier);
        return;
    end
    error("ciearq:MissingExpectedError", "Expected error %s was not raised.", expectedIdentifier);
end

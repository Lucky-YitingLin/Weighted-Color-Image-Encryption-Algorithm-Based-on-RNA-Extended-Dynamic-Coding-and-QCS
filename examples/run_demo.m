%RUN_DEMO Execute an end-to-end CIEA-RQ encryption and decryption example.
%   Run this script from any MATLAB working directory. It locates the project,
%   loads the retained paper-associated example, writes a reproducible cipher
%   image to examples/output, and checks that decryption is lossless.

projectRoot = fileparts(fileparts(mfilename("fullpath")));
addpath(genpath(fullfile(projectRoot, "src")));

inputPath = fullfile(projectRoot, "examples", "input", "4.2.07.tiff");
outputDirectory = fullfile(projectRoot, "examples", "output");
if ~isfolder(outputDirectory)
    mkdir(outputDirectory);
end

plaintext = imread(inputPath);
[ciphertext, keyHex] = ciearq_encrypt(plaintext);
recovered = ciearq_decrypt(ciphertext, keyHex);

assert(isequal(plaintext, recovered), "CIEA-RQ round-trip recovery failed.");
imwrite(ciphertext, fullfile(outputDirectory, "4.2.07-cipher.png"));

figure("Name", "CIEA-RQ demonstration");
tiledlayout(1, 3, "Padding", "compact", "TileSpacing", "compact");
nexttile; imshow(plaintext); title("Plaintext");
nexttile; imshow(ciphertext); title("Ciphertext");
nexttile; imshow(recovered); title("Recovered");

fprintf("CIEA-RQ demonstration completed. Key: %s\n", keyHex);
fprintf("Ciphertext written to %s\n", outputDirectory);

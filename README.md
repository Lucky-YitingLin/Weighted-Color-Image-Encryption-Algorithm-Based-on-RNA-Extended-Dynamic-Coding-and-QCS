# CIEA-RQ: Weighted Color Image Encryption

[简体中文](README.zh-CN.md) | [Paper](docs/paper/ciea-rq-paper.pdf)

This repository contains a documented MATLAB implementation of **CIEA-RQ**, the weighted color-image encryption scheme described in:

> Zhang, X. et al. *Weighted Color Image Encryption Algorithm Based on RNA Extended Dynamic Coding and Quantum Chaotic System*. **Entropy** 2025, 27, 852. [https://doi.org/10.3390/e27080852](https://doi.org/10.3390/e27080852)

The implementation follows the paper's high-/low-bit-plane design: the visually important high four bits undergo 3-D scrambling, rotation, inversion, RNA extended dynamic coding, and diffusion; the low four bits use a lightweight XOR stage; both streams are then cross-iteratively diffused.

> **Research software notice.** This is a reproducible research implementation, not an audited cryptographic library. Do not use it alone to protect production, regulated, or safety-critical data. In particular, keys must be transmitted and stored through an independently secure mechanism.

## Highlights

- Implements the paper's 384 complementary RNA extended coding rules and the three published RNA operation tables.
- Uses a SHA-256 digest of the plaintext image to derive eight quantum Logistic-map parameter sets.
- Provides a clear encryption/decryption API, an executable demonstration, and a deterministic round-trip test.
- Validates input type, channel count, dimensions, and key representation before processing.
- Keeps source code, documentation, sample data, tests, and the reference paper in separate directories.

## Requirements

- MATLAB R2022b or later.
- No third-party MATLAB toolbox is required by the core algorithm. The demonstration uses MATLAB's standard image I/O and display functions.
- A `uint8`, RGB image whose height and width are both divisible by 4.

## Quick Start

Start MATLAB in the repository root and run:

```matlab
addpath(genpath("src"));
run("examples/run_demo.m");
```

The demonstration encrypts `examples/input/4.2.07.tiff`, writes the ciphertext to `examples/output/`, decrypts it with the returned key, and verifies lossless recovery. The output directory is ignored by Git.

For use in your own script:

```matlab
addpath(genpath("src"));

plaintext = imread("path/to/rgb-image.png");
[ciphertext, keyHex] = ciearq_encrypt(plaintext);

% Send and retain keyHex through a secure, separate channel.
recovered = ciearq_decrypt(ciphertext, keyHex);
assert(isequal(plaintext, recovered));
```

`keyHex` is the 64-character hexadecimal SHA-256 digest used to derive the chaotic-map parameters. It is intentionally returned by encryption because a receiver cannot reconstruct a plaintext-dependent key from ciphertext alone.

## Repository Layout

```text
.
├── src/                    # Public API and internal CIEA-RQ building blocks
├── examples/
│   ├── input/              # One paper-associated RGB example image
│   └── run_demo.m          # End-to-end encryption/decryption demonstration
├── tests/
│   └── test_round_trip.m   # Deterministic functional test
├── docs/
│   └── paper/              # Reference paper distributed with this repository
├── README.md               # English documentation
├── README.zh-CN.md         # Chinese documentation
└── LICENSE                 # Apache License 2.0
```

## API

| Function | Description |
| --- | --- |
| `ciearq_encrypt(plaintext)` | Encrypts a valid RGB `uint8` image and returns `[ciphertext, keyHex]`. |
| `ciearq_decrypt(ciphertext, keyHex)` | Reconstructs the plaintext from a valid ciphertext and its matching key. |
| `ciearq_key_from_image(image)` | Returns the image-derived SHA-256 key material used by the paper. |

The public functions are in `src/`; other files in that directory are implementation helpers. Read the function help text for dimensions, inputs, outputs, and processing details.

## Algorithm Outline

1. Hash plaintext pixel bytes with SHA-256 and derive eight parameter sets for the quantum Logistic map.
2. Split each RGB channel into high and low four-bit planes.
3. On high planes, apply `4 x 4 x 4` block permutation, three-axis block rotation, bit inversion, and RNA extended dynamic coding/diffusion.
4. XOR low nibbles with a chaotic sequence.
5. Cross-iteratively diffuse the high and low nibble streams modulo 16, then reassemble RGB ciphertext.
6. Apply the exact inverse stages in reverse order for decryption.

The implementation uses `16` when reassembling a high and low nibble, which is the correct base-16 composition for an 8-bit pixel.

## Migration from the Legacy Layout

The historical `RNA...` directory, its monolithic scripts, duplicated helpers, and bulk experiment images were removed from the active project layout. Use the maintained equivalents below:

| Legacy asset | Maintained replacement |
| --- | --- |
| `main.m` / `only_encryption.m` / `only_decryption.m` | `examples/run_demo.m` |
| `encryption.m` | `ciearq_encrypt.m` |
| `decryption.m` | `ciearq_decrypt.m` |
| `hash.m` and `char2dec.m` | `ciearq_key_from_image.m` and `ciearq_parameters.m` |

The new API returns the key explicitly and validates its input, eliminating the legacy decryption demo's dependence on a locally available plaintext image.

## Verification

Run the deterministic functional test:

```matlab
addpath(genpath("src"));
run("tests/test_round_trip.m");
```

The test checks exact recovery on a small synthetic RGB image, verifies deterministic ciphertext generation for the same input, and confirms that invalid dimensions and invalid keys are rejected.

## Limitations and Reproducibility Notes

- This implementation accepts only `uint8` RGB images with height and width divisible by 4 because the scheme partitions high bit planes into `4 x 4 x 4` blocks.
- Results can differ across MATLAB releases or hardware when floating-point chaotic trajectories differ. Preserve the MATLAB release and key material when reproducing experiments.
- The original repository included a large set of research images and historical ciphertext outputs. They were not runtime dependencies, so only one paper-associated example input is retained to keep cloning practical.
- The code implements the published method for study and experiment. Security claims should be evaluated independently for any real deployment.

## Citation

If you use this repository, please cite the paper:

```bibtex
@article{zhang2025ciearq,
  author  = {Zhang, Xiangyu and Wen, Heping and Feng, Wei and Kang, Shenghao and Xie, Zhiyu and Zhang, Xuexi and Lin, Yiting},
  title   = {Weighted Color Image Encryption Algorithm Based on RNA Extended Dynamic Coding and Quantum Chaotic System},
  journal = {Entropy},
  volume  = {27},
  number  = {8},
  pages   = {852},
  year    = {2025},
  doi     = {10.3390/e27080852}
}
```

## License

This project is licensed under the [Apache License 2.0](LICENSE).

## Version Note

This open-source code may contain minor version differences due to factors such as personnel changes, laboratory relocation, and equipment damage. It may be an early demo version or an intermediate version from an iterative repair process, but the core ideas and implementation methods of the corresponding project remain consistent.

# Feistel Network Cipher
A hardware-implemented 16-round pipelined Feistel network cipher with DES-inspired components (S-boxes, permutations, and key scheduling), written in Verilog. This hardware block can reliably encrypt and decrypt plaintext messages to achieve confidentiality in the process of communication. It takes a 64-bit key, a 64-bit plaintext, an active high reset signal and a clock signal as inputs, and outputs 64-bit ciphertext. Once the pipeline is filled, the design can output one ciphertext per clock cycle.

## Features
- 16-round Feistel network architecture
- Pipelined hardware design for improved throughput
- DES-inspired S-box substitution layer
- Bit-level permutation stages
- Key scheduling module
- Supports both encryption and decryption

## Simulation using gtkwave
![Simulation](sim.png)
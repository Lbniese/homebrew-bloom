# Lbniese Homebrew tap

## bloom-seal

Experimental, unaudited C++23 age v1 encryption engine. Do not use as the sole
protection for critical production data. See the project repository and
release notes for limitations and security disclosures:
https://github.com/Lbniese/bloom-seal

```sh
brew trust lbniese/bloom   # Homebrew 7+ requires trusting third-party taps
brew install lbniese/bloom/bloom-seal
```

Source releases are immutable and checksummed in `Formula/bloom-seal.rb`.

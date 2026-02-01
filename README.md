# Sofinco-DHEater

**Author:** Sofinco ([@levouinse](https://github.com/levouinse))  
**Repository:** [sofinco-dheater](https://github.com/levouinse/sofinco-dheater)

Production-ready security testing tool combining powerful DHE attack and HTTP flood capabilities.

## Features

### DHEater (Python)
- D(HE)at attack implementation ([CVE-2002-20001](https://nvd.nist.gov/vuln/detail/CVE-2002-20001))
- TLS and SSH protocol support
- Multi-threaded attack with real-time statistics
- Configurable key sizes (2048-8192 bits)
- Built-in DHE support detection
- Fail2ban integration configs

### HTTP Flood (Golang)
- High-performance HTTP GET/POST flood
- Real-time statistics (RPS, bandwidth, success rate)
- Advanced user-agent rotation (Chrome, Firefox, Safari, Edge)
- Random referer generation
- Custom header support
- Connection pooling and keep-alive
- TLS 1.0-1.3 support
- Automatic retry mechanism

## Quick Start

### Installation
```bash
git clone https://github.com/levouinse/sofinco-dheater.git
cd sofinco-dheater
chmod +x install.sh
./install.sh
```

### DHEater Usage
```bash
# TLS attack
dheat --protocol tls --thread-num 10 tls://target.com:443

# SSH attack with custom key size
dheat --protocol ssh --key-size 4096 --thread-num 20 ssh://target.com:22
```

### HTTP Flood Usage
```bash
cd golang-httpflood

# GET flood
./httpflood https://target.com 1000 get 60 nil

# POST flood with custom headers
./httpflood https://target.com 500 post 30 header.txt
```

## Advanced Features

### HTTP Flood Statistics
Real-time monitoring:
- Total requests sent
- Success/failure rate
- Requests per second (RPS)
- Bandwidth usage (MB/s)

### User-Agent Rotation
Automatically rotates between:
- Chrome (latest versions)
- Firefox (latest versions)
- Safari (latest versions)
- Microsoft Edge
- Search engine bots

### Connection Management
- Automatic connection pooling
- Keep-alive support
- Timeout handling
- Retry mechanism
- TLS optimization

## Installation Details

See [INSTALLATION.md](INSTALLATION.md) for:
- System requirements
- Detailed installation steps
- Docker setup
- Troubleshooting

## Project Structure

```
sofinco-dheater/
├── dheater/              # DHEater Python component
│   ├── dheater/          # Main package
│   ├── data/             # DH parameters (2048-8192 bits)
│   ├── tools/            # Utility scripts
│   ├── fail2ban/         # Fail2ban configs
│   └── test/             # Unit tests
├── golang-httpflood/     # HTTP Flood Go component
│   ├── httpflood.go      # Main program (production-ready)
│   └── header.txt.example # Example custom headers
├── install.sh            # Quick installer
├── test.sh               # Test suite
├── sofinco-dheater.sh    # Interactive wrapper
└── Makefile              # Build automation
```

## Legal Notice

⚠️ **FOR AUTHORIZED TESTING ONLY**

This tool is designed for:
- Authorized penetration testing
- Security research
- Educational purposes

**Unauthorized use is illegal.** Always obtain written permission before testing any system.

## License

- **DHEater**: Apache License 2.0 (Original: Szilárd Pfeiffer)
- **HTTP Flood**: MIT License (Original: LeeOn123)
- **Integration**: MIT License (Sofinco)

See [LICENSE](LICENSE) for details.

## Credits

- **DHEater**: Original implementation by Szilárd Pfeiffer
- **HTTP Flood**: Original implementation by LeeOn123
- **CryptoLyzer**: Cryptographic protocol analyzer
- **Integration & Enhancement**: Sofinco ([@levouinse](https://github.com/levouinse))

## Technical Details

### D(HE)at Attack
Exploits the computational cost of Diffie-Hellman Ephemeral key exchange to exhaust server CPU resources. Supports multiple key sizes and protocols.

### HTTP Flood
Uses Go goroutines for massive concurrency, sending thousands of requests per second with intelligent header rotation and connection management.

## Support

- **Issues**: [GitHub Issues](https://github.com/levouinse/sofinco-dheater/issues)
- **Author**: [@levouinse](https://github.com/levouinse)

## Disclaimer

This tool is provided "as is" without warranty. Use at your own risk. The authors are not responsible for any misuse or damage caused by this tool.

Always ensure you have proper authorization before conducting any security testing.


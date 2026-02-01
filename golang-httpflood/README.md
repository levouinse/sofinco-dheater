# Sofinco-DHEater HTTP Flood Component

**Part of:** [Sofinco-DHEater](https://github.com/levouinse/sofinco-dheater)  
**Author:** Sofinco (@levouinse)  
**Original:** LeeOn123

High-performance HTTP flood tool written in Go with advanced features.

## Features

- ✓ HTTP GET/POST flood attacks
- ✓ Real-time statistics (RPS, bandwidth, success rate)
- ✓ Advanced user-agent rotation (Chrome, Firefox, Safari, Edge, IE, Bots)
- ✓ Random referer generation (16+ sources)
- ✓ Custom header support
- ✓ Connection pooling and keep-alive
- ✓ TLS 1.0-1.3 support
- ✓ Automatic retry mechanism
- ✓ Thread-safe atomic counters
- ✓ Connection timeout handling
- ✓ Beautiful CLI output

## Installation

```bash
go build httpflood.go
```

Or use the main installer:
```bash
cd ..
./install.sh
```

## Usage

```bash
./httpflood <url> <threads> <get/post> <seconds> <header.txt/nil>
```

### Examples

**GET Flood:**
```bash
./httpflood https://example.com 1000 get 60 nil
```

**POST Flood with Custom Headers:**
```bash
./httpflood https://example.com 500 post 30 header.txt
```

**High Intensity:**
```bash
./httpflood https://example.com 5000 get 120 nil
```

## Parameters

- `<url>`: Target URL (http:// or https://)
- `<threads>`: Number of goroutines (recommended: 1000-5000)
- `<get/post>`: Attack mode
- `<seconds>`: Duration in seconds
- `<header.txt/nil>`: Custom header file or "nil" for default

## Custom Headers

Create a `header.txt` file:
```
Accept: text/html
User-Agent: Custom Agent
Referer: https://example.com
Connection: Keep-Alive
```

## Statistics

Real-time display shows:
- Total requests sent
- Successful requests
- Failed requests
- Requests per second (RPS)
- Bandwidth (MB/s)

## Performance Tips

1. **Linux Users:** Run `ulimit -n 999999` before starting
2. **Optimal Threads:** 1000-5000 for most systems
3. **Monitor:** Use `htop` to watch system resources
4. **Network:** Faster connection = better performance

## Technical Details

- **Language:** Go 1.19+
- **Concurrency:** Goroutines
- **Statistics:** Atomic operations
- **TLS:** crypto/tls with InsecureSkipVerify
- **Timeout:** 10s connection, 30s deadline
- **Requests per connection:** 100

## Docker

```bash
docker build -t sofinco-httpflood .
docker run --rm sofinco-httpflood https://example.com 1000 get 60 nil
```

## Legal Notice

⚠️ **FOR AUTHORIZED TESTING ONLY**

This tool is for:
- Authorized penetration testing
- Security research
- Educational purposes

**Unauthorized use is illegal.**

## License

MIT License - See [LICENSE](LICENSE)

## Credits

- Original: LeeOn123
- Enhanced: Sofinco (@levouinse)
- Repository: https://github.com/levouinse/sofinco-dheater


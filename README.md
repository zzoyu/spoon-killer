# Spoon Killer CLI

A simple command-line tool to keep awake in rust
just keep rapping ur page's forehead

## Usage

### Basic Usage

```bash
# Ping every 5 minutes (default)
spoon https://your-service.herokuapp.com

# Ping every 10 minutes
spoon https://your-service.herokuapp.com --term 10

# Short form
spoon https://your-service.herokuapp.com -t 2
```

### Options

- `<URL>` - Target URL to ping (required)
- `-t, --term <MINUTES>` - Interval between pings in minutes (default: 5)
- `-h, --help` - Show help information
- `-V, --version` - Show version information

### Examples

```bash
# Keep Heroku app awake (ping every 5 minutes)
spoon https://myapp.herokuapp.com

# More frequent pings for critical services (every 1 minute)
spoon https://api.example.com/health -t 1

# Less frequent pings for development (every 30 minutes)
spoon https://dev.example.com --term 30
```

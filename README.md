# kill-port

Kill any process running on a given port. One command. No dependencies.

```
$ kill-port 8080
Killed node (PID 24601) on port 8080 [SIGTERM]
Done. 1 process(es) killed on port 8080
```

Works on **macOS** and **Linux**. Zero dependencies — uses tools already on your system (`lsof`, `ss`, or `fuser`).

---

## Install

**One-line install (recommended):**

```bash
curl -fsSL https://raw.githubusercontent.com/Shirish-Singh/kill-port/main/install.sh | bash
```

**Or manually:**

```bash
git clone https://github.com/Shirish-Singh/kill-port.git
cd kill-port
chmod +x kill-port
sudo cp kill-port /usr/local/bin/
```

**Homebrew (macOS):**

> Coming soon — star the repo to stay updated!

---

## Usage

```bash
kill-port <port> [options]
```

| Option | Description |
|---|---|
| `-f`, `--force` | Force kill with SIGKILL (instead of graceful SIGTERM) |
| `-d`, `--dry` | Dry run — show what would be killed without killing it |
| `-v`, `--version` | Print version |
| `-h`, `--help` | Show help |

### Examples

```bash
# Kill whatever is running on port 8080
kill-port 8080

# Force kill a stubborn process on port 3000
kill-port 3000 -f

# See what's on port 5432 without killing it
kill-port 5432 --dry

# Kill a process on a privileged port
sudo kill-port 80
```

---

## How It Works

`kill-port` finds the process ID (PID) bound to a TCP port using whichever tool is available on your system:

1. **`lsof`** — available by default on macOS and most Linux distros
2. **`ss`** — modern Linux socket tool (fallback)
3. **`fuser`** — classic Linux fallback

It then sends `SIGTERM` (or `SIGKILL` with `-f`) to cleanly stop the process.

---

## Uninstall

```bash
curl -fsSL https://raw.githubusercontent.com/Shirish-Singh/kill-port/main/uninstall.sh | bash
```

Or just:

```bash
sudo rm /usr/local/bin/kill-port
```

---

## Why?

Every developer has been here:

```
Error: listen EADDRINUSE: address already in use :::8080
```

The fix is always the same — find the PID, kill it. But the command is different on every OS, hard to remember, and annoying to type:

```bash
# macOS
lsof -ti :8080 | xargs kill -9

# Linux
fuser -k 8080/tcp

# Also Linux
ss -tlnp 'sport = :8080'   # ...then manually kill the PID
```

`kill-port` replaces all of that with one command that works everywhere.

---

## Contributing

Contributions are welcome! Feel free to open an issue or submit a pull request.

1. Fork the repo
2. Create your feature branch (`git checkout -b feature/awesome`)
3. Commit your changes (`git commit -m 'Add awesome feature'`)
4. Push to the branch (`git push origin feature/awesome`)
5. Open a Pull Request

---

## License

[MIT](LICENSE) — use it however you want.

# launchd Jobs

## com.spyle.invest.trigger-check

Runs `src/triggers/check_triggers.rb` every hour. Evaluates 8 market downturn triggers against live data (CBOE, FRED, VanguardAccounts CSV) and fires macOS notifications when thresholds are breached.

---

## Install

```bash
cp launchd/com.spyle.invest.trigger-check.plist ~/Library/LaunchAgents/
launchctl load ~/Library/LaunchAgents/com.spyle.invest.trigger-check.plist
```

`RunAtLoad: true` — fires immediately on load.

---

## Daily Commands

```bash
# Run now (don't wait for next hour)
launchctl start com.spyle.invest.trigger-check

# Stop a currently running instance
launchctl stop com.spyle.invest.trigger-check

# Disable (won't run again until re-loaded)
launchctl unload ~/Library/LaunchAgents/com.spyle.invest.trigger-check.plist

# Re-enable
launchctl load ~/Library/LaunchAgents/com.spyle.invest.trigger-check.plist

# Check if loaded
launchctl list | grep invest
```

The `list` output columns are: `PID  LastExitCode  Label`
- PID present = currently running
- `LastExitCode 0` = last run succeeded
- Non-zero exit = check the error log

---

## Logs

```bash
# Last run output
cat /tmp/com.spyle.invest.trigger-check.out

# Errors only
cat /tmp/com.spyle.invest.trigger-check.err

# Tail live during a run
tail -f /tmp/com.spyle.invest.trigger-check.out
```

Logs are at `/tmp/` — cleared on reboot.

---

## After Editing the Plist

launchd caches the plist on load. Must reload after any edit:

```bash
launchctl unload ~/Library/LaunchAgents/com.spyle.invest.trigger-check.plist
cp launchd/com.spyle.invest.trigger-check.plist ~/Library/LaunchAgents/
launchctl load ~/Library/LaunchAgents/com.spyle.invest.trigger-check.plist
```

---

## Uninstall

```bash
launchctl unload ~/Library/LaunchAgents/com.spyle.invest.trigger-check.plist
rm ~/Library/LaunchAgents/com.spyle.invest.trigger-check.plist
```

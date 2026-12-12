# windows-time-sync

A Windows batch script that configures the Windows Time service to sync with internet NTP servers and then forces an immediate clock resync.

## Contents

- `UpdateTime_Admin.bat`: the script

## What it does

1. Checks for administrator rights. If they are missing, it relaunches itself with a UAC elevation prompt.
2. Sets the Windows Time service (`w32time`) to start automatically and starts it.
3. Configures these NTP peers: `time.windows.com`, `time.nist.gov`, and `pool.ntp.org`.
4. Forces a clock resync with `w32tm /resync /force`.
5. Shows the current system time and waits for a keypress.

## Usage

1. Download `UpdateTime_Admin.bat`.
2. Double-click it, or right-click it and choose **Run as administrator**.
3. Approve the UAC prompt.
4. Wait for "Time update complete!" and press any key to close the window.

## Requirements

- Windows with the Windows Time service (`w32time`).
- An internet connection to reach the NTP servers.

## Notes

- The script does not change any user account privileges. It only requests temporary elevation.
- If a step fails, the script prints an error message and pauses so you can read it.

# twoface

Switch between git identities from the command line.

## Usage

```
tf [personal|school|status|setup]
```

| Command | Description |
|---|---|
| `tf personal` | Switch to personal GitHub identity |
| `tf school` | Switch to school UCSC GitLab identity |
| `tf status` | Show which profile is currently active (default) |
| `tf setup` | Configure profile names and emails |

## Setup

Run `tf setup` to configure your profiles interactively. Values are saved to `~/.config/twoface/config` and loaded on every run. Press Enter to keep the current value for any field.

## Installation

Copy `tf` to somewhere on your `$PATH`:

```bash
cp tf ~/.local/bin/tf
```

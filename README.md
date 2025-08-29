# SAR - Sync AI Rules

A Homebrew package for syncing AI software rules between different agent rule files using soft links. Automatically detects rule files and provides an interactive UI to select the main one when multiple exist.

## Installation

### From this repository (development)

```bash
brew install --formula ./Formula/sar.rb
```

### From Homebrew tap (when published)

```bash
brew tap onee/sar
brew install sar
```

## Usage

### Default behavior - Sync all rules
```bash
sar                                  # Auto-sync all agent rule files
sar --dry-run                       # Preview changes without applying
```

When multiple rule files are found, `sar` will show an interactive menu to select the main file:
```
Multiple rule files found. Please select the main one to sync from:

  1. .cursorrules (245 bytes)
  2. CLAUDE.md (180 bytes) (symlink)
  3. AGENTS.md (167 bytes)

Enter your choice (1-3): 1
```

### Check sync status
```bash
sar --status                        # Show current sync status
```

### Remove all soft links
```bash
sar --unlink                        # Remove all soft links
sar --unlink --dry-run             # Preview what would be removed
```

### Other options
```bash
sar --help                         # Show help message
sar --version                      # Show version
```

## Features

- **Auto-detection**: Automatically finds all agent rule files in current directory
- **Interactive selection**: When multiple files exist, shows a menu to choose the main one  
- **Safe operations**: Automatically backs up existing files before creating soft links
- **Smart sync**: Only syncs to other detected rule files, avoiding self-linking
- **Dry run mode**: Preview changes before applying them
- **Status checking**: See current sync relationships with color-coded output
- **Colorized output**: Clear visual feedback with colored terminal output

## Supported Rule Files

- `.cursorrules` - Cursor IDE project rules
- `CLAUDE.md` / `claude.md` - Claude AI instructions
- `AGENTS.md` / `agents.md` - General AI agent instructions  
- `.cursor-rules` / `cursor-rules.md` - Alternative Cursor formats

## File Structure

- `bin/sar` - Main shell script
- `Formula/sar.rb` - Homebrew formula
- `README.md` - This documentation

## Development

To test locally:
```bash
./bin/sar --version
./bin/sar --help
```

## License

MIT
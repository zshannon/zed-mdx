# Zed MDX Extension

MDX language support for Zed editor with proper syntax highlighting for JSX/TSX components and markdown.

## Features

- Syntax highlighting for MDX files
- JSX/TSX component highlighting with distinction between HTML elements and React components
- Markdown syntax highlighting (headings, lists, code blocks, etc.)
- Proper comment support for MDX (`{/* */}`)

## Installation

### Option 1: Local Development Install (Current)
This extension is currently installed as a local development extension.

### Option 2: Install from GitHub
1. Clone this repository to `~/.config/zed/extensions/mdx`
2. Restart Zed or reload extensions

### Option 3: Manual Installation
1. Create directory: `~/.config/zed/extensions/mdx`
2. Copy all files from this repository to that directory
3. Restart Zed

## Usage

The extension automatically activates for `.mdx` files.

### Commenting
- Toggle comments with `Cmd+/` (Mac) or `Ctrl+/` (PC)
- Comments use MDX syntax: `{/* comment */}`

## Development

To modify the extension:
1. Edit files in `~/.config/zed/extensions/mdx/`
2. Reload extensions in Zed

### File Structure
```
mdx/
├── extension.toml          # Extension metadata and grammar configuration
├── languages/
│   └── mdx/
│       ├── config.toml     # Language configuration
│       └── highlights.scm  # Syntax highlighting rules
└── grammars/
    └── mdx/                # Tree-sitter MDX grammar (auto-downloaded)
```

## Credits

- Tree-sitter MDX grammar from [srazzak/tree-sitter-mdx](https://github.com/srazzak/tree-sitter-mdx)
- Built for [Zed](https://zed.dev)

## License

MIT
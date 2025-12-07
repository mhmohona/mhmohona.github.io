# Setup Instructions

## Prerequisites

This project uses `asdf` for version management. If you don't have it installed:

```bash
git clone https://github.com/asdf-vm/asdf.git ~/.asdf --branch v0.14.0
echo '. "$HOME/.asdf/asdf.sh"' >> ~/.bashrc
source ~/.bashrc
```

## Install Required Versions

1. Add plugins (if not already added):
```bash
asdf plugin add elixir
asdf plugin add erlang
asdf plugin add nodejs
```

2. Install versions:
```bash
asdf install erlang 26.2.0
asdf install elixir 1.16.0
asdf install nodejs 20.11.0  # or latest LTS
```

3. Set local versions:
```bash
cd /home/mohona/Desktop/github/mhmohona.github.io
asdf local erlang 26.2.0
asdf local elixir 1.16.0
asdf local nodejs 20.11.0
```

4. Verify installations:
```bash
elixir --version
mix --version
node --version
npm --version
```

## Project Setup

1. Install Elixir dependencies:
```bash
mix deps.get
```

2. Install Node.js dependencies:
```bash
npm install --prefix assets
```

3. Set up assets (Tailwind, esbuild):
```bash
mix assets.setup
```

4. Start the server:
```bash
mix phx.server
```

Visit `http://localhost:4000`

## Troubleshooting

If `mix` command not found:
- Make sure asdf is loaded: `source ~/.bashrc` or restart terminal
- Run `asdf reshim` after installing versions

If `npm` command not found:
- Install Node.js via asdf: `asdf install nodejs 20.11.0`
- Or install system npm: `sudo apt install npm`

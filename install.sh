# Set default shell (zsh)
sudo chsh $(which zsh)

# Install every apt package
sudo apt update && sudo apt upgrade
sudo apt install build-essential ripgrep fzf stow tmux gcc rustup zsh

# Install oh-my-zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
echo 'alias vim=nvim' >> ~/.zshrc
source ~/.zshrc

# Load configuration files
git clone https://github.com/MatBerg10/dotfiles ~/.dotfiles
stow ~/.dotfiles/nvim ~/.dotfiles/tmux ~/.dotfiles/starship

# Install starship
curl -fLOsS https://starship.rs/install.sh | sh
starship init zsh >> ~/.zshrc

# Install nvim
curl -fLOsS https://github.com/neovim/neovim/releases/download/latest/nvim-linux-x86_64.tar.gz
tar -xvf nvim-linux-x86_64.tar.gz 
sudo ln -s ~/nvim-linux-x86_64/bin/nvim /usr/local/bin

# Install tpm
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm

# Install cargo
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable
cargo install cargo

# Install treesitter-cli
cargo install --locked tree-sitter-cli

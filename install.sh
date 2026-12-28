echo " Install every apt package"
sudo apt update && sudo apt upgrade -y
sudo apt install build-essential ripgrep fzf stow tmux gcc rustup zsh git

echo " Set default shell (zsh)"
sudo chsh -s "$(which zsh)" "$USER"
cd ~

echo " Install oh-my-zsh"
rm -rf ~/.oh-my-zsh/
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
echo 'alias vim=nvim' >> ~/.zshrc

echo " Load configuration files"
stow -d ~/.dotfiles -t ~ nvim starship tmux

echo " Install starship"
curl -fLsS https://starship.rs/install.sh | sh -s -- -y
starship init zsh >> ~/.zshrc

echo " Install nvim"
curl -fLOsS https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
rm -rf ~/nvim-linux-x86_64
tar -xvf nvim-linux-x86_64.tar.gz 
sudo rm -f /usr/local/bin/nvim
sudo ln -s ~/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
rm ~/nvim-linux-x86_64.tar.gz

echo " Install tpm"
rm -rf ~/.config/tmux/plugins/tpm/
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm

echo " Install cargo"
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
. "$HOME/.cargo/env"
rustup toolchain install stable

echo " Install treesitter-cli"
cargo install --locked tree-sitter-cli

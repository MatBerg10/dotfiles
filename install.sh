echo " Install every apt package"
sudo apt update && sudo apt upgrade
sudo apt install build-essential ripgrep fzf stow tmux gcc rustup zsh git

echo " Set default shell (zsh)"
sudo chsh -s $(which zsh)
cd ~

echo " Install oh-my-zsh"
rm -rf ~/.oh-my-zsh/
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
echo 'alias vim=nvim' >> ~/.zshrc
source ~/.zshrc

echo " Load configuration files"
stow ~/.dotfiles/nvim ~/.dotfiles/tmux ~/.dotfiles/starship

echo " Install starship"
curl -fLOsS https://starship.rs/install.sh | sh
starship init zsh >> ~/.zshrc

echo " Install nvim"
curl -fLOsS https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
tar -xvf nvim-linux-x86_64.tar.gz 
rm /usr/local/bin/nvim
sudo ln -s ~/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
rm ~/nvim-linux-x86_64.tar.gz

echo " Install tpm"
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm

echo " Install cargo"
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
rustup toolchain install stable
cargo install cargo

echo " Install treesitter-cli"
cargo install --locked tree-sitter-cli

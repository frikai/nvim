git clone https://github.com/frikai/nvim
cd nvim
sudo dnf install nvim
sudo dnf install pip
sudo dnf install jetbrains-mono-fonts
pip install pylatexenc

# begin clanker-generated font install
mkdir -p ~/.local/share/fonts/JetBrainsMono
curl -L https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz -o /tmp/JetBrainsMono.tar.xz
tar -xf /tmp/JetBrainsMono.tar.xz -C ~/.local/share/fonts/JetBrainsMono
rm /tmp/JetBrainsMono.tar.xz
fc-cache -fv
mkdir -p ~/.local/share/konsole
kwriteconfig6 --file ~/.local/share/konsole/JetBrains.profile --group General --key Name "JetBrains"
kwriteconfig6 --file ~/.local/share/konsole/JetBrains.profile --group Appearance --key Font "JetBrainsMono Nerd Font,11,-1,5,400,0,0,0,0,0,0,0,0,0,0,1"
kwriteconfig6 --file ~/.config/konsolerc --group "Desktop Entry" --key DefaultProfile "JetBrains.profile"
# end clanker-generated font install

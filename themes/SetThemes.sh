#!/bin/bash

#names of the configs
configs=(SamuraiTree WitchKingOfAngmar LostInGloomyForest EzioInVault)
#chosing a random config
nbOfConfig=${#configs[@]}
configNumber=$((1 + $RANDOM % $nbOfConfig))
chosenConfig=${configs[$((configNumber - 1))]}

#change niri
cat ~/.config/themes/$chosenConfig/niri/config.kdl dms >~/.config/niri/actualConfig.kdl
niri msg action load-config-file
#change wallpaper
option="customThemeFile"
newPath="$HOME/.config/themes/$chosenConfig/dms/$chosenConfig.json"
sed -i "s|\"$option\"[[:space:]]*:.*|\"$option\" : \"$newPath\",|" $HOME/.config/dms/settings.json
#change wallpaper
dms ipc call wallpaper set "$HOME/.config/themes/$chosenConfig/$chosenConfig.png"
#change fuzzel
cp ~/.config/themes/$chosenConfig//fuzzel/fuzzel.ini ~/.config/fuzzel/fuzzel.ini

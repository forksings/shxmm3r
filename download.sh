#!/bin/bash
# i skidded a bit copying the download logic from https://discord.com/channels/419123358698045453/1402699981206327366 
valid_boards="ambassador banon brask brya clapper coral corsola cyan dedede edgar elm enguarde fizz glimmer grunt hana hatch jacuzzi kalista kefka kukui lulu nami nissa octopus orco puff pyro reef reks relm sand sentry snappy stout strongbad tidus trogdor ultima volteer zork"
download_board()
{
        echo "Downloading file from https://dl.cros.download/files/${board}/${board}.zip..."
        wget -q "https://dl.cros.download/files/${board}/${board}.zip" -O "./${board}.zip" || exit 1
        unzip ${board}.zip
        rm ./${board}.zip
}

read -p "enter board you wanna download a raw shim for >  " board
found="no"

for item in $valid_boards; do
    if [ "$board" = "$item" ]; then
        found="yes"
    fi
done

if [ "$found" = "no" ]; then
    echo "Error: invalid board"
    exit 1
fi
download_board
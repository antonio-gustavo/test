#!/bin/bash
# Seta wallpaper estático no macOS Tahoe (26) via desktoppr, rodando como o usuário logado.

wallpaperPath="/Library/Desktop Pictures/Radial Sky Blue.heic"  # imagem que VOCÊ empacotou
desktoppr="/usr/local/bin/desktoppr"

currentUser=$(stat -f "%Su" /dev/console)

# só age se tiver usuário real na sessão gráfica
if [ "$currentUser" = "loginwindow" ] || [ -z "$currentUser" ]; then
    exit 0
fi

# desktoppr mexe em config de user space -> tem que rodar como o usuário
launchctl asuser "$(id -u "$currentUser")" sudo -u "$currentUser" \
    "$desktoppr" "$wallpaperPath"

exit 0

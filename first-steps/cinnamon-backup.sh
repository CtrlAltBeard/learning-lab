#!bin/bash

tar -czf ~/Cinnamon-backups/cinnamon-backup-$(date +%Y%m%d_%H%M%S).tar.gz \
  ~/.cinnamon/ \
  ~/.config/cinnamon-session/ \
  ~/.local/share/cinnamon/ \
  ~/.config/dconf/ \
  ~/.config/gtk-3.0/ \
  ~/.config/gtk-4.0/ \
  ~/.config/nemo/ \
  ~/.themes/ \
  ~/.icons/ \
  ~/.fonts/ \
  ~/.config/Trolltech.conf 2>/dev/null

echo "Backup complete: ~/Cinnamon-backups/cinnamon-backup-*.tar.gz"


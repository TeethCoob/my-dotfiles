getAdwaitaScheme="$(gsettings get org.gnome.desktop.interface color-scheme)"
if [ "$getAdwaitaScheme" = "'prefer-dark'" ]; then
  gsettings set org.gnome.desktop.interface color-scheme prefer-light && gsettings set org.gnome.desktop.interface color-scheme prefer-dark;
else
  gsettings set org.gnome.desktop.interface color-scheme prefer-dark && gsettings set org.gnome.desktop.interface color-scheme prefer-light;
fi

{ lib, ... }:
{
  home.pointerCursor.x11.enable = lib.mkForce false;

  stylix = {
    enableReleaseChecks = false;
    targets = {
      blender.enable = false;
      btop.enable = false;
      cava.rainbow.enable = true;
      dunst.enable = false;
      emacs.enable = false;
      firefox = {
        enable = true;
        profileNames = [ "default" ];
        colorTheme.enable = false;
        firefoxGnomeTheme.enable = true;
      };
      fish.enable = true;
      forge.enable = false;
      gdu.enable = false;
      gedit.enable = false;
      ghostty.enable = true;
      gnome.enable = false;
      gtk = {
        enable = true;
        flatpakSupport.enable = false;
      };
      gtksourceview.enable = false;
      helix.enable = true;
      hyprland.hyprpaper.enable = false;
      kde.enable = false;
      kitty.enable = false;
      mako.enable = false;
      neovide.enable = false;
      neovim.enable = false;
      nixos-icons.enable = false;
      noctalia-shell.enable = false;
      noctalia.enable = false;
      obsidian.enable = false;
      opencode.enable = false;
      qt.enable = true;
      rofi.enable = false;
      spicetify.enable = false;
      swaync.enable = false;
      sxiv.enable = false;
      vencord.enable = false;
      vesktop.enable = false;
      vscode.enable = false;
      vscodium.enable = false;
      waybar.enable = false;
      xresources.enable = false;
      zed.enable = false;
    };
  };
}

{ pkgs, lib, ... }:
{
  home = {
    enableNixpkgsReleaseCheck = false;
    homeDirectory = "/home/ilham";
    packages = with pkgs; [
      geminicommit
    ];
    pointerCursor.x11.enable = lib.mkForce false;
    stateVersion = "27.05";
    username = "ilham";
  };
}

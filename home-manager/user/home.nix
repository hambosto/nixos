{ lib, ... }: {
  home = {
    homeDirectory = "/home/ilham";
    pointerCursor.x11.enable = lib.mkForce false;
    stateVersion = "27.05";
    username = "ilham";
  };
}

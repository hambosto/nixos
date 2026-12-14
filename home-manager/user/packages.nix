{ pkgs, ... }:
{
  home.packages = with pkgs; [
    freepi-bridge
    geminicommit
    meetingly
    pavucontrol
  ];
}

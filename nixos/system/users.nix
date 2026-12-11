{ pkgs, ... }:
{
  users.mutableUsers = false;
  users.users.ilham.extraGroups = [ "wheel" ];
  users.users.ilham.hashedPassword = "$y$j9T$Lbwif0l9QnHjD7TG0Xekp/$zwD2gb/43zdE4nBSTibnjVg1fzulII7us1I2xB75QB6";
  users.users.ilham.isNormalUser = true;
  users.users.ilham.shell = pkgs.fish;
}

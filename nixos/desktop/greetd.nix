{
  config,
  lib,
  pkgs,
  ...
}:
let
  tomlFormat = pkgs.formats.toml { };
  configFile = {
    background.kind = "matrix";
    display = {
      align_greeting = "center";
      greeting = "Access is restricted to authorized personnel only.";
      issue = false;
      show_time = true;
    };
    layout = {
      container_padding = 1;
      prompt_padding = 1;
      widgets = {
        status_position = "bottom";
        time_position = "top";
      };
      width = 80;
      window_padding = 2;
    };
    power.use_setsid = false;
    remember = {
      session = true;
      user_session = true;
      username = true;
    };
    secret = {
      characters = "*";
      mode = "characters";
    };
    session.command = "${lib.getExe' config.programs.umbriel.package "start-umbriel"}";
    theme = {
      action = "bright-blue";
      border = "white";
      button = "bright-red";
      container = "black";
      greet = "yellow";
      input = "white";
      prompt = "magenta";
      text = "green";
      time = "blue";
      title = "cyan";
    };
  };
in
{
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${lib.getExe pkgs.tuigreet} --config ${tomlFormat.generate "config.toml" configFile}";
        user = "greeter";
      };
    };
  };
}

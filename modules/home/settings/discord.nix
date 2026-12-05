{ config, ... }:

{
  home.file."${config.xdg.configHome}/discord/settings.json".force = true;
}

{ config, pkgs, ... }: {
  programs.git = {
    enable = true;
    settings.user = {
      email = "peejaywk@gmail.com";
      name = "peejaywk";
    };
  };
}

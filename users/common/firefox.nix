{ pkgs, inputs, ... }:
{
  programs.firefox = {
    enable = true;
    # Keep the existing profile where it is (26.05 moved the default to ~/.config).
    configPath = ".mozilla/firefox";
    profiles.default = {
      extensions.packages = with inputs.firefox-addons.packages."x86_64-linux"; [
        bitwarden
        ublock-origin
        sponsorblock
        youtube-shorts-block
        darkreader
      ];
    };
  };
}

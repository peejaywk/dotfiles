# Shared by the machines with a screen: keyboard layout, printing and sound.
{ ... }:

{
  services.xserver.xkb = {
    layout = "gb";
    variant = "";
  };

  services.printing.enable = true;

  # Sound with PipeWire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
}

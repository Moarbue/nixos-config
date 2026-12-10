{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    # Proton-GE is picked per game in Steam (Properties → Compatibility),
    # updated with your flake instead of through protonup-qt.
    extraCompatPackages = [ pkgs.proton-ge-bin ];
    # remotePlay.openFirewall = true;
    # localNetworkGameTransfers.openFirewall = true;
  };

  programs.gamemode.enable = true;
  programs.gamescope.enable = true; # lets you run `gamescope -f -W 1920 -H 1080 -- %command%`

  environment.systemPackages = [ pkgs.mangohud ];

  # ATK mice: let the logged-in user open the raw HID interface (ATK HUB via WebHID).
  # Must be a udev package (rule number < 73), not extraRules (99-local),
  # otherwise the uaccess tag is applied too late.
  services.udev.packages = [
    (pkgs.writeTextDir "lib/udev/rules.d/70-atk-mouse.rules" ''
      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373b", TAG+="uaccess"
    '')
  ];
}

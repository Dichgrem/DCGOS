{
  hostname,
  lib,
  pkgs,
  ...
}: let
  inherit (import ../../hosts/${hostname}/env.nix) WM;
in
  lib.mkIf (WM == "niri") {
    programs.niri = {
      enable = true;
      useNautilus = false;
    };

    environment.systemPackages = [pkgs.xwayland-satellite];

    # Keep the existing portal behavior and avoid referencing the disabled gnome-keyring.
    xdg.portal.config.niri = lib.mkForce {
      default = ["gtk"];
      "org.freedesktop.impl.portal.FileChooser" = ["gtk"];
      "org.freedesktop.impl.portal.RemoteDesktop" = ["gnome"];
      "org.freedesktop.impl.portal.ScreenCast" = ["gnome"];
      "org.freedesktop.impl.portal.Screenshot" = ["gnome"];
    };
  }

{pkgs, ...}: {
  home.file.".local/share/fcitx5/rime" = {
    force = true;
    recursive = true;
    source = pkgs.fetchFromGitHub {
      hash = "sha256-XdML1fVMCDZY2SXGpwiiZzvEwH5Ylt2BAVgWE50JOlc=";
      owner = "gaboolic";
      repo = "rime-frost";
      tag = "1.0.6";
    };
  };

  i18n.inputMethod = {
    enable = true;
    fcitx5 = {
      addons = with pkgs; [
        fcitx5-gtk
        fcitx5-rime
        qt6Packages.fcitx5-qt
        libsForQt5.fcitx5-qt
      ];
      waylandFrontend = true;
    };
    type = "fcitx5";
  };
}

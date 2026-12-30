{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    silver-searcher
  ];

  fonts = {
    packages = with pkgs; [
      maple-mono.NF
      maple-mono.CN
      noto-fonts-color-emoji
    ];
  };

  homebrew = {
    enable = true;
    #enableFishIntegration = true;
    onActivation = {
      autoUpdate = true;
      upgrade = false;
      # 'zap': Uninstalls any brew app not listed here.
      # This enforces that your Nix config is the single source of truth.
      cleanup = "uninstall";
    };
    brews = [
      "cmus"
    ];

    casks = [
      "emacs-app"
      "clash-verge-rev"
      "visual-studio-code"
      "wechat"
      "snipaste"
      "google-chrome"
      "wpsoffice-cn"
      "localsend"
      "motrix"
      "adrive"
      "calibre"
    ];
  };

}

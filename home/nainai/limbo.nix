{
  pkgs,
  myPkgs,
  config,
  inputs,
  ...
}: {
  imports = [
    ./common.nix
    ./pi.nix
    inputs.sops-nix.homeManagerModules.sops
  ];

  sops = {
    age.keyFile = "/home/nainai/.config/sops/age/keys.txt";
    secrets = {
      "github-token" = {
        sopsFile = ../../secrets/secrets.yaml;
        format = "yaml";
      };
      "obsidian-api-key" = {
        sopsFile = ../../secrets/secrets.yaml;
        format = "yaml";
      };
    };
  };

  home.sessionVariables = {
    OBSIDIAN_API_KEY = "$(${pkgs.coreutils}/bin/cat ${config.sops.secrets."obsidian-api-key".path})";
  };

  home.sessionPath = ["$HOME/.local/bin"];
  home.packages = with pkgs; [
    myPkgs.eden-emu
    krita
    pdftk
    sqlitebrowser
    yazi
    openrgb
    smartmontools
  ];

  programs.thunderbird = {
    enable = true;
    profiles.nainai.isDefault = true;
  };
}

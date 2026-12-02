{
  pkgs,
  inputs,
  config,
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
    # gh expects token contents, not the sops-nix secret path.
    GH_TOKEN = "$(${pkgs.coreutils}/bin/cat ${config.sops.secrets."github-token".path})";
    OBSIDIAN_API_KEY = "$(${pkgs.coreutils}/bin/cat ${config.sops.secrets."obsidian-api-key".path})";
  };

  home.packages = with pkgs; [
    nix-tree
    tailcat
    duckdb
    prek
    sqlit-tui
    calibre
  ];
  manual.manpages.enable = false; # Doc framework is broken, so let's stop updating this
  services.opensnitch-ui.enable = true;

  programs.thunderbird = {
    enable = true;
    profiles.nainai.isDefault = true;
  };

  programs.devenv.enable = true;
}

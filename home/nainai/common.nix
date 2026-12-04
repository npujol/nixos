{
  unstablePkgs,
  lib,
  pkgs,
  config,
  inputs,
  myPkgs,
  ...
}: {
  imports = [
    ../../shared/nix.nix
    ../common/features/cmds.nix
    ../common/features/mpv.nix
    ../common/features/playwright.nix
    ../common/features/git.nix
    ../common/features/kitty.nix
    ../common/features/fish.nix
    ../common/features/syncthing.nix
    ../common/features/gtk.nix
    ../common/features/ytdlp.nix
    ../common/features/session-variables.nix
    ../common/features/default-apps.nix
    ../common/features/neovim.nix
    ../common/features/hyprland.nix
    ../common/features/noctalia.nix
  ];

  home = {
    username = lib.mkDefault "nainai";
    homeDirectory = lib.mkDefault "/home/${config.home.username}";
    stateVersion = lib.mkDefault "26.05";
    enableNixpkgsReleaseCheck = false;
  };

  my.neovim.enable = true;

  nix = {
    package = pkgs.nix;
    settings = {
      experimental-features = ["nix-command" "flakes"];
      warn-dirty = false;
    };
  };

  home.packages = with pkgs;
  with builtins;
  with lib; [
    myPkgs.llama-cpp-vulkan
    rclone
    alejandra
    android-tools
    anki
    autossh
    bash-language-server
    bc
    btop
    cachix
    # calibre
    cheese
    clinfo
    croc
    ddcutil
    devenv
    dmidecode
    doggo
    docker
    docker-compose
    docker-compose-language-service
    file
    flameshot
    freefilesync
    gcc
    gopls
    golangci-lint-langserver
    gparted
    hugo
    htop
    jq
    kubectl
    kubectx
    kubernetes-helm
    lm_sensors
    lsof
    lua-language-server
    markdownlint-cli
    markdownlint-cli2
    markdown-oxide
    ncdu
    nerd-fonts.symbols-only
    nil
    nmap
    nodejs_24
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    obsidian
    opencommit
    p7zip
    patool
    pciutils
    pipenv
    powertop
    pre-commit
    python312
    rancher
    ripgrep
    rsync
    rustup
    simple-http-server
    sshuttle
    steam-run
    tdrop
    tinymist
    tree-sitter
    unrar
    unzip
    util-linux
    uv
    vscode
    wget
    xclip
    xh
    zen-browser
    zpaq
    (unstablePkgs.iosevka-bin.override {variant = "SGr-IosevkaTermSS07";})
    (unstablePkgs.ruff)
    (unstablePkgs.typst)
    (unstablePkgs.wineWow64Packages.staging)
    nvtop
    gimp
    sops
    thunar
    pwvucontrol
    openspec
    libreoffice
    zathura
    inkscape
    whisper-cpp-vulkan
    python313Packages.huggingface-hub
    voxtype-vulkan
    geeqie
    darktable
  ];

  #--------------------------------------------------------------------
  # In this section we configure the user services, such as: mpris-proxy, etc.
  #--------------------------------------------------------------------
  programs = {
    home-manager.enable = true;
    fzf.enable = true;
    firefox.enable = true;
    bat.enable = true;
    direnv.enable = true;
    direnv.nix-direnv.enable = true;
    git = {
      signing.key = "/home/nainai/.ssh/id_ed25519.pub";
    };
  };

  fonts.fontconfig.enable = true;
  qt.enable = true;

  #---------------------------------------------------------------------------
  # In this section we configure the user services, such as: mpris-proxy, etc.
  #---------------------------------------------------------------------------
  services.tailscale-systray.enable = true;
  xdg.configFile."wireplumber/wireplumber.conf.d/10-bluetooth.conf".text = ''
    wireplumber.settings = {
       bluetooth.autoswitch-to-headset-profile = false
    }
  '';
  services.udiskie = {
    enable = true;
    automount = true;
  };
}

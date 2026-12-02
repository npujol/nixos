# Defines the git configurations
{pkgs, ...}: {
  home.packages = with pkgs; [
    delta
    git-absorb
    git-standup
  ];

  programs.delta.enableGitIntegration = true;
  programs.git = {
    enable = true;
    lfs.enable = true;

    settings.user.email = "naivy.luna@gmail.com";
    settings.user.name = "npujol";
    signing.format = "ssh";

    ignores = [
      ".direnv"
      ".envrc"
      ".pi"
    ];

    settings = {
      protocol = {version = 2;};

      rerere = {enabled = true;};
      status = {short = true;};
      diff = {
        algorithm = "histogram";
        indentheuristic = true;
      };
      push = {default = "current";};
      pull = {rebase = true;};
      rebase = {autoStash = true;};
      commit = {gpgsign = true;};
      tag = {gpgsign = true;};
      feature = {manyFiles = true;};
      url = {
        "ssh://git@github.com/" = {
          insteadOf = "https://github.com/";
        };
      };
      alias = {
        undone-commit = "reset --soft HEAD~1";
        co = "checkout";
      };
    };
  };

  programs.gh = {enable = true;};
}

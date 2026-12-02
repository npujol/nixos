{pkgs, ...}: {
  packages = with pkgs; [
    gitleaks
    trivy
    semgrep
    osv-scanner
    ripsecrets
    shellcheck
    ruff
    pyright
    biome
    alejandra
    statix
    deadnix
    sops
    jq
    prek
  ];

  scripts = {
    scan-secrets = {
      description = "gitleaks over the full git history and the working tree";
      exec = ''
        gitleaks git . --no-banner --redact && gitleaks dir . --no-banner --redact
      '';
    };
    scan-vulns = {
      description = "trivy + osv-scanner on repository lockfiles";
      exec = ''
        trivy fs --scanners vuln,misconfig,secret --skip-dirs result --exit-code 1 . &&
          osv-scanner scan source --recursive .
      '';
    };
    scan-sast = {
      description = "semgrep with the default community rules";
      exec = ''
        semgrep scan --error --metrics=off --exclude result --config p/default .
      '';
    };
    lint-python = {
      description = "Lint and type-check repository Python code";
      exec = ''
        ruff check home --exclude '**/.venv/**' && pyright home
      '';
    };
    lint-typescript = {
      description = "Lint JavaScript and TypeScript sources";
      exec = ''
        biome check home/features/pi home/scripts
      '';
    };
    check = {
      description = "all hooks on all files plus nix flake check";
      exec = ''
        prek run --all-files && nix flake check
      '';
    };
  };

  git-hooks = {
    package = pkgs.prek;
    excludes = [
      "(^|/)\\.devenv/"
      "(^|/)node_modules/"
      "(^|/)\\.venv/"
      "^result"
      # A whitespace fix would change the built artifact.
      "\\.keylayout$"
      "(^|/)package-lock\\.json$"
    ];
    hooks = {
      alejandra.enable = true;
      statix.enable = true;
      deadnix.enable = true;
      shellcheck.enable = true;
      end-of-file-fixer.enable = true;
      trim-trailing-whitespace.enable = true;
      check-yaml.enable = true;
      check-json.enable = true;
      check-merge-conflicts.enable = true;
      check-added-large-files = {
        enable = true;
        args = ["--maxkb" "5120"];
      };
      detect-private-keys.enable = true;
      detect-aws-credentials.enable = true;
      detect-credentials.enable = true;
      ripsecrets.enable = true;
      gitleaks.enable = true;
      sops-encrypted = {
        enable = true;
        name = "sops-encrypted";
        description = "refuse plaintext secrets: every secrets/*.yaml must carry a sops block";
        entry = "${pkgs.bash}/bin/bash -c 'for f in \"$@\"; do grep -q \"^sops:\" \"$f\" || { echo \"$f is not sops-encrypted\"; exit 1; }; done' --";
        files = "^secrets/.*\\.ya?ml$";
      };
    };
  };

  enterTest = "check";
}

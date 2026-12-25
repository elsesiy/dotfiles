{ pkgs, unstable, lib, username, ... }:
let
  isWork = username == "jelsesiy"; # same rule as is_work in nvim/lua/env.lua
in {

  home.username = lib.mkDefault "${username}";
  home.homeDirectory = lib.mkDefault "/home/${username}";

  home.stateVersion = "26.05";

  home.packages = [
    pkgs.bat
    pkgs.binutils
    pkgs.buf
    pkgs.clang-tools
    unstable.claude-agent-acp
    pkgs.crane
    pkgs.curl
    pkgs.fd
    pkgs.fx
    pkgs.fzf
    pkgs.delta
    pkgs.gh-dash
    pkgs.git
    pkgs.glow
    pkgs.gum
    pkgs.gnused
    # https://github.com/nvim-pack/nvim-spectre/issues/101
    (pkgs.writeShellScriptBin "gsed" "exec ${pkgs.gnused}/bin/sed \"$@\"")
    unstable.go
    unstable.golangci-lint
    unstable.govulncheck
    pkgs.graphviz
    pkgs.grpcurl
    pkgs.hyperfine
    pkgs.jdk
    pkgs.jq
    unstable.kind
    pkgs.krew
    pkgs.kubebuilder
    pkgs.kubectl
    pkgs.kubectx
    pkgs.lolcat
    pkgs.lua
    pkgs.luajitPackages.luarocks
    pkgs.less
    pkgs.meld
    pkgs.ncdu
    pkgs.nodejs_22
    pkgs.openssl
    pkgs.pet
    pkgs.podman
    pkgs.postgresql
    pkgs.procs
    pkgs.protobuf
    # pkgs.prr
    pkgs.python3
    pkgs.python312Packages.pip
    pkgs.ripgrep
    pkgs.ruby
    pkgs.rubyPackages.psych
    pkgs.sd
    unstable.snitch
    pkgs.spotify-player
    pkgs.taskwarrior-tui
    pkgs.taskwarrior3
    pkgs.tcptraceroute
    pkgs.tldr
    pkgs.tokei
    pkgs.tree-sitter
    pkgs.tzdata
    pkgs.vhs
    pkgs.watch
    pkgs.wget
    pkgs.wireshark
    pkgs.wrk
    pkgs.xh
    pkgs.yq

    # rust
    unstable.cargo
    unstable.cargo-edit
    unstable.clippy
    unstable.rust-analyzer
    unstable.rustc
    unstable.rustfmt
  ] ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
    pkgs.ghostty.terminfo # remote shells inherit TERM=xterm-ghostty from local ghostty
  ];

  home.sessionVariables = {
    TERMINFO_DIRS = "$HOME/.nix-profile/share/terminfo:/etc/profiles/per-user/$USER/share/terminfo";
    PATH = "$HOME/.nix-profile/bin:/etc/profiles/per-user/$USER/bin:$PATH";
  };

  nix = {
    extraOptions = ''
      experimental-features = nix-command flakes
      auto-optimise-store = true
      trusted-users = root ${username}
    '';
    gc = {
      automatic = true;
      options = "--delete-older-than 30d";
    };
    package = lib.mkDefault pkgs.nixVersions.stable;
  };

  # jdtls debug bundle, read by nvim/lua/plugins/java.lua
  xdg.dataFile."nvim/nix/java-debug".source =
    "${unstable.vscode-extensions.vscjava.vscode-java-debug}/share/vscode/extensions/vscjava.vscode-java-debug/server";

  # neotest-java test runner, same hash as the one the plugin pins
  xdg.dataFile."nvim/neotest-java/junit-platform-console-standalone-6.0.3.jar".source = pkgs.fetchurl {
    url = "https://repo1.maven.org/maven2/org/junit/platform/junit-platform-console-standalone/6.0.3/junit-platform-console-standalone-6.0.3.jar";
    hash = "sha256-O6DWFQr3khShQR+eovvvhk7vaLaMiaF/ZywLib/506I=";
  };

  programs = {
    home-manager.enable = true;

    man.generateCaches = false;

    fish = {
      enable = true;
      # nix-darwin resets PATH on shell start, which drops the rex dir Rex adds
      interactiveShellInit = ''
        if set -q REX_BIN_DIR
          fish_add_path --path --prepend --move $REX_BIN_DIR
        end
      '';
    };

    atuin = {
      enable = true; # default shell integration
      settings = {
        style = "compact";
      };
    };

    eza.enable = true; # default shell integration

    gh = {
      enable = true;
      settings = {
        editor = "nvim";
        git_protocol = "ssh";
      };
    };

    neovim = {
      enable = true;
      package = unstable.neovim-unwrapped;

      defaultEditor = true;
      sideloadInitLua = true;
      viAlias = true;
      vimAlias = true;
      vimdiffAlias = true;

      # language servers, debug adapters, formatters and linters (replaces mason.nvim)
      extraPackages = with unstable; [
        # dap
        delve
        # nixpkgs ships the adapter only as part of the VS Code extension.
        # stable: unstable is not cached for darwin and fails to build
        (pkgs.writeShellScriptBin "codelldb" ''exec ${pkgs.vscode-extensions.vadimcn.vscode-lldb}/share/vscode/extensions/vadimcn.vscode-lldb/adapter/codelldb "$@"'')

        # lsp
        bash-language-server
        docker-compose-language-service
        dockerfile-language-server
        gopls
        jdt-language-server
        lua-language-server
        ruff
        yaml-language-server

        # formatting
        gofumpt
        google-java-format
        gotools # goimports
        nixfmt
        shfmt
        stylua
        yamlfix

        # lint
        golangci-lint
        hadolint
        shellcheck
        sqlfluff
        yamllint

        # spelling
        codespell
      ] ++ lib.optionals isWork [
        terraform-ls
        tflint
        tfsec
      ] ++ lib.optionals (!isWork) [
        nil
        pkgs.zls # must match pkgs.zig
      ];
    };

    starship = {
      enable = true;
      enableTransience = true;
    };

    yazi = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
      enableZshIntegration = true;
    };

    zellij = {
      enable = true;
      # Rex multiplexes on macOS
      attachExistingSession = pkgs.stdenv.hostPlatform.isLinux;
      exitShellOnExit = pkgs.stdenv.hostPlatform.isLinux;
      enableFishIntegration = pkgs.stdenv.hostPlatform.isLinux;
    };

    zoxide = {
      enable = true; # default shell integrations
      options = ["--cmd cd"];
    };
  };
}

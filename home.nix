# Everything here is shared by every machine; keep machine-specific bits in flake.nix.
{ config, pkgs, ... }:

let
  # A link to a file in this checkout (not a copy in the Nix store), for configs you edit
  # often: changes apply at once, without a switch. Assumes the checkout is at ~/src/home.
  live = path: config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/src/home/${path}";
in
{
  home.stateVersion = "26.05"; # the release this was started on; don't bump it with updates
  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    ripgrep
    fd
    htop
    tree
  ];

  home.sessionVariables.EDITOR = "nvim";
  home.sessionPath = [ "$HOME/.local/bin" ];

  # --- Shells: bash (prism's login shell) and zsh (the Mac's), with the same aliases ---
  home.shellAliases = {
    vim = "nvim";
    tls = "tmux list-sessions";
    ta = "tmux attach-session -t";
    grep = "grep --color=auto --exclude=tags --exclude-dir=build -nI";
    p3 = "python3";
  };
  programs.bash = {
    enable = true;
    historyControl = [ "ignoredups" "erasedups" ];
    # Prompt: "prism ~/src/avio $ ", host (magenta), path with ~ for home (bold blue), $ (green, red after a
    # failed command). No blank line before it (NixOS's has one). Colours come from the terminal theme.
    initExtra = ''
      set -o vi
      PS1='\[\e[35m\]\h\[\e[0m\] \[\e[1;34m\]\w\[\e[0m\] \[\e[$(( $? ? 31 : 32 ))m\]\$\[\e[0m\] '
    '';
  };
  programs.zsh = {
    enable = true;
    defaultKeymap = "viins";
    history.ignoreDups = true;
    initContent = ''
      bindkey '^R' history-incremental-search-backward
      PROMPT='%F{magenta}%m%f %B%F{blue}%~%f%b %(?.%F{green}.%F{red})$%f '
    '';
  };

  # --- Git ---
  programs.git = {
    enable = true;
    settings = {
      user.name = "Nicholas Smith";
      user.email = "thesmithdynasty@gmail.com";
      init.defaultBranch = "main";
      pull.rebase = true;
    };
  };

  # --- tmux (config edited live in files/tmux) ---
  programs.tmux.enable = true;
  xdg.configFile."tmux/tmux.conf".source = live "files/tmux/tmux.conf";

  # --- Neovim: plugins pinned by Nix, settings edited live in files/nvim/init.vim ---
  programs.neovim = {
    enable = true;
    plugins = with pkgs.vimPlugins; [
      ctrlp-vim
      vim-airline
      vim-fugitive
      vim-surround
      vim-unimpaired
    ];
    extraConfig = "source ${config.home.homeDirectory}/src/home/files/nvim/init.vim";
  };

  # --- Scripts ---
  home.file.".local/bin/tm".source = live "bin/tm";
  home.file.".local/bin/vrep".source = live "bin/vrep";
}

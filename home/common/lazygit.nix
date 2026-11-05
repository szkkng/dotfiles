{ ... }:
{
  programs.lazygit = {
    enable = true;
    settings = {
      gui = {
        nerdFontsVersion = "3";
      };
      keybinding = {
        universal = {
          scrollUpMain = "<up>";
          scrollDownMain = "<down>";
        };
      };
    };
  };

  home.shellAliases = {
    lg = "lazygit";
  };
}

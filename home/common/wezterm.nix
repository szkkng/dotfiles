{
  pkgs,
  lib,
  ...
}:
{
  programs.wezterm = {
    enable = true;
    settings = {
      default_prog = [ "${pkgs.fish}/bin/fish" ];
      font = lib.generators.mkLuaInline ''wezterm.font("JetbrainsMono Nerd Font")'';
      font_size = 14;
      enable_tab_bar = false;

      adjust_window_size_when_changing_font_size = false;
      window_close_confirmation = "NeverPrompt";
      window_decorations = "RESIZE";
      window_padding = {
        left = 10;
        right = 10;
        top = 5;
        bottom = 5;
      };

      scrollback_lines = 1000;
      send_composed_key_when_left_alt_is_pressed = false;
      send_composed_key_when_right_alt_is_pressed = false;
    };
  };
}

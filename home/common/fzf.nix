{ ... }:
{
  programs.fzf = {
    enable = true;
    defaultOptions = [ "--height=40%" ];
    fileWidget.options = [
      "--walker-skip .git,node_modules,target"
      "--preview 'bat -n --color=always {}'"
    ];
  };
}

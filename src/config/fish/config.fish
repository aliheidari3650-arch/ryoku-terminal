# Ryoku-style Fish configuration (portable across Fedora, Debian, and Ubuntu)

if test -d $HOME/.local/bin
  fish_add_path $HOME/.local/bin
end

if not set -q RYOKU_BASE_OS
  if test -r /etc/os-release
    set -l _os_name (awk -F= '/^NAME=/{gsub(/"/,"",$2); print $2; exit}' /etc/os-release | awk '{print $1}')
    if test -n "$_os_name"
      set -gx RYOKU_BASE_OS "$_os_name"
    else
      set -gx RYOKU_BASE_OS Linux
    end
  else
    set -gx RYOKU_BASE_OS Linux
  end
end

if status is-interactive
  set -g fish_greeting

  # Exact Ryoku dark Fish syntax palette (red commands, cream params)
  set -g fish_color_normal         F1F3E4
  set -g fish_color_command        e2342a
  set -g fish_color_keyword        e83b30
  set -g fish_color_param          F1F3E4
  set -g fish_color_option         CCD0CF
  set -g fish_color_quote          A3C293
  set -g fish_color_redirection    8AA9CC
  set -g fish_color_end            e83b30
  set -g fish_color_error          FF6B6B
  set -g fish_color_comment        949699
  set -g fish_color_operator       93D4E0
  set -g fish_color_escape         93D4E0
  set -g fish_color_autosuggestion 949699

  # Ryoku branded system dossier on terminal open
  if command -v ryoku-fastfetch >/dev/null 2>&1
    ryoku-fastfetch
  end

  # Floating-pill lambda prompt
  if command -v starship >/dev/null 2>&1
    starship init fish | source
  end

  # Smart cd jumper
  if command -v zoxide >/dev/null 2>&1
    zoxide init fish --cmd cd | source
  end

  # fzf + fd / fdfind integration
  set -l _fd_cmd ""
  if command -v fd >/dev/null 2>&1
    set _fd_cmd fd
  else if command -v fdfind >/dev/null 2>&1
    set _fd_cmd fdfind
  end
  if test -n "$_fd_cmd"
    set -gx FZF_DEFAULT_COMMAND "$_fd_cmd --hidden --follow --exclude .git"
    set -gx FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"
    set -gx FZF_ALT_C_COMMAND "$_fd_cmd --type d --hidden --follow --exclude .git"
  end

  if command -v fzf >/dev/null 2>&1
    fzf --fish | source 2>/dev/null; or true
  end

  # Modern CLI aliases
  if command -v eza >/dev/null 2>&1
    alias ls 'eza -lh --group-directories-first --icons=auto'
    alias lsa 'ls -a'
    alias lt 'eza --tree --level=2 --long --icons --git'
    alias lta 'lt -a'
  end

  if command -v bat >/dev/null 2>&1
    alias cat 'bat --paging=never'
  else if command -v batcat >/dev/null 2>&1
    alias bat 'batcat'
    alias cat 'batcat --paging=never'
  end

  # Manual `fontsize` helper (auto-scale off by default so top banner stays fixed)
  if test "$TERM_PROGRAM" = ghostty -o "$TERM" = xterm-ghostty
    set -q RYOKU_AUTOSCALE; or set -g RYOKU_AUTOSCALE 0

    function _ryoku_ghostty_on_winch --on-signal WINCH
      if test "$RYOKU_AUTOSCALE" = 1; and test -f "$HOME/.config/ghostty/autoscale.py"
        python3 "$HOME/.config/ghostty/autoscale.py" --winch >/dev/null 2>&1 &
        disown 2>/dev/null
      end
    end

    function fontsize --description "Resize Ghostty text manually or toggle window auto-scaling"
      set -l script "$HOME/.config/ghostty/autoscale.py"
      if test (count $argv) -eq 0
        echo "font-size: "(python3 "$script" get)"pt (auto-scale on window resize: "(test "$RYOKU_AUTOSCALE" = 1; and echo on; or echo off)")"
        return 0
      end
      switch $argv[1]
        case auto on
          set -g RYOKU_AUTOSCALE 1
          python3 "$script" --winch
          echo "Auto-scale on window resize: ON ("(python3 "$script" get)"pt)"
        case off
          set -g RYOKU_AUTOSCALE 0
          echo "Auto-scale on window resize: OFF"
        case + up
          set -g RYOKU_AUTOSCALE 0
          python3 "$script" step 1
        case - down
          set -g RYOKU_AUTOSCALE 0
          python3 "$script" step -1
        case reset
          set -g RYOKU_AUTOSCALE 1
          python3 "$script" reset
        case '*'
          set -g RYOKU_AUTOSCALE 0
          python3 "$script" set $argv[1]
      end
    end
  end
end

# Personal overrides (loaded last)
test -f $__fish_config_dir/user.fish; and source $__fish_config_dir/user.fish

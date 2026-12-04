# ============================================================
#  ~/.zshrc  —  Catppuccin Mocha (truecolor)
# ============================================================

# ---------- History ----------
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
unsetopt SHARE_HISTORY
setopt INC_APPEND_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE

setopt NO_HUP
setopt NO_CHECK_JOBS

# ---------- Completion (menu có màu) ----------
autoload -Uz compinit && compinit -d ~/.cache/zcompdump
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*:descriptions' format '%F{#cba6f7}%B-- %d --%b%f'
zstyle ':completion:*:messages'     format '%F{#f9e2af}%d%f'
zstyle ':completion:*:warnings'     format '%F{#f38ba8}-- không tìm thấy --%f'
zstyle ':completion:*:corrections'  format '%F{#a6e3a1}-- %d (lỗi: %e) --%f'

# ---------- Màu file: ls / eza / completion ----------
# Ưu tiên vivid (theme chuẩn), nếu chưa cài thì dùng bảng màu thủ công bên dưới
if command -v vivid >/dev/null 2>&1; then
  export LS_COLORS="$(vivid generate catppuccin-mocha)"
else
  export LS_COLORS='rs=38;2;205;214;244:no=38;2;205;214;244:fi=38;2;205;214;244:di=1;38;2;137;180;250:ln=38;2;137;220;235:mh=38;2;137;220;235:or=4;38;2;243;139;168:mi=4;38;2;243;139;168:pi=38;2;249;226;175:so=38;2;245;194;231:do=38;2;245;194;231:bd=38;2;250;179;135:cd=38;2;250;179;135:ex=1;38;2;166;227;161:su=1;38;2;49;50;68;48;2;243;139;168:sg=1;38;2;49;50;68;48;2;249;226;175:ca=1;38;2;49;50;68;48;2;250;179;135:tw=1;38;2;49;50;68;48;2;166;227;161:ow=1;38;2;137;180;250;48;2;69;71;90:st=1;38;2;49;50;68;48;2;137;180;250:*.tar=38;2;243;139;168:*.gz=38;2;243;139;168:*.tgz=38;2;243;139;168:*.zip=38;2;243;139;168:*.xz=38;2;243;139;168:*.bz2=38;2;243;139;168:*.7z=38;2;243;139;168:*.rar=38;2;243;139;168:*.zst=38;2;243;139;168:*.lz4=38;2;243;139;168:*.lzma=38;2;243;139;168:*.z=38;2;243;139;168:*.deb=38;2;243;139;168:*.rpm=38;2;243;139;168:*.apk=38;2;243;139;168:*.jar=38;2;243;139;168:*.war=38;2;243;139;168:*.iso=38;2;243;139;168:*.img=38;2;243;139;168:*.png=38;2;245;194;231:*.jpg=38;2;245;194;231:*.jpeg=38;2;245;194;231:*.gif=38;2;245;194;231:*.webp=38;2;245;194;231:*.svg=38;2;245;194;231:*.bmp=38;2;245;194;231:*.ico=38;2;245;194;231:*.avif=38;2;245;194;231:*.tiff=38;2;245;194;231:*.heic=38;2;245;194;231:*.xcf=38;2;245;194;231:*.psd=38;2;245;194;231:*.mp4=38;2;250;179;135:*.mkv=38;2;250;179;135:*.webm=38;2;250;179;135:*.avi=38;2;250;179;135:*.mov=38;2;250;179;135:*.flv=38;2;250;179;135:*.wmv=38;2;250;179;135:*.m4v=38;2;250;179;135:*.mp3=38;2;116;199;236:*.flac=38;2;116;199;236:*.wav=38;2;116;199;236:*.ogg=38;2;116;199;236:*.m4a=38;2;116;199;236:*.opus=38;2;116;199;236:*.aac=38;2;116;199;236:*.wma=38;2;116;199;236:*.pdf=38;2;249;226;175:*.doc=38;2;249;226;175:*.docx=38;2;249;226;175:*.odt=38;2;249;226;175:*.rtf=38;2;249;226;175:*.xls=38;2;249;226;175:*.xlsx=38;2;249;226;175:*.ods=38;2;249;226;175:*.ppt=38;2;249;226;175:*.pptx=38;2;249;226;175:*.odp=38;2;249;226;175:*.epub=38;2;249;226;175:*.mobi=38;2;249;226;175:*.djvu=38;2;249;226;175:*.txt=38;2;186;194;222:*.md=38;2;186;194;222:*.rst=38;2;186;194;222:*.org=38;2;186;194;222:*.tex=38;2;186;194;222:*.csv=38;2;186;194;222:*.tsv=38;2;186;194;222:*.py=38;2;148;226;213:*.js=38;2;148;226;213:*.mjs=38;2;148;226;213:*.ts=38;2;148;226;213:*.jsx=38;2;148;226;213:*.tsx=38;2;148;226;213:*.rs=38;2;148;226;213:*.go=38;2;148;226;213:*.c=38;2;148;226;213:*.h=38;2;148;226;213:*.cpp=38;2;148;226;213:*.hpp=38;2;148;226;213:*.cc=38;2;148;226;213:*.java=38;2;148;226;213:*.kt=38;2;148;226;213:*.lua=38;2;148;226;213:*.rb=38;2;148;226;213:*.php=38;2;148;226;213:*.cs=38;2;148;226;213:*.swift=38;2;148;226;213:*.zig=38;2;148;226;213:*.nix=38;2;148;226;213:*.el=38;2;148;226;213:*.vim=38;2;148;226;213:*.pl=38;2;148;226;213:*.dart=38;2;148;226;213:*.scala=38;2;148;226;213:*.hs=38;2;148;226;213:*.sh=38;2;166;227;161:*.bash=38;2;166;227;161:*.zsh=38;2;166;227;161:*.fish=38;2;166;227;161:*.ps1=38;2;166;227;161:*.bat=38;2;166;227;161:*.json=38;2;180;190;254:*.yaml=38;2;180;190;254:*.yml=38;2;180;190;254:*.toml=38;2;180;190;254:*.ini=38;2;180;190;254:*.conf=38;2;180;190;254:*.cfg=38;2;180;190;254:*.xml=38;2;180;190;254:*.desktop=38;2;180;190;254:*.service=38;2;180;190;254:*.env=38;2;180;190;254:*.properties=38;2;180;190;254:*.html=38;2;137;220;235:*.htm=38;2;137;220;235:*.css=38;2;137;220;235:*.scss=38;2;137;220;235:*.sass=38;2;137;220;235:*.less=38;2;137;220;235:*.vue=38;2;137;220;235:*.svelte=38;2;137;220;235:*.lock=38;2;108;112;134:*.log=38;2;108;112;134:*.tmp=38;2;108;112;134:*.bak=38;2;108;112;134:*.swp=38;2;108;112;134:*.old=38;2;108;112;134:*.orig=38;2;108;112;134:*.pid=38;2;108;112;134:*.cache=38;2;108;112;134:*.o=38;2;127;132;156:*.a=38;2;127;132;156:*.so=38;2;127;132;156:*.ko=38;2;127;132;156:*.class=38;2;127;132;156:*.pyc=38;2;127;132;156:*.pyo=38;2;127;132;156:*.elc=38;2;127;132;156:*.obj=38;2;127;132;156:*.dll=38;2;127;132;156:*.exe=38;2;127;132;156:*.bin=38;2;127;132;156:*.ttf=38;2;245;224;220:*.otf=38;2;245;224;220:*.woff=38;2;245;224;220:*.woff2=38;2;245;224;220:*.db=38;2;242;205;205:*.sql=38;2;242;205;205:*.sqlite=38;2;242;205;205:*.sqlite3=38;2;242;205;205:*.sqlitedb=38;2;242;205;205:*.gpg=38;2;203;166;247:*.asc=38;2;203;166;247:*.pem=38;2;203;166;247:*.crt=38;2;203;166;247:*.key=38;2;203;166;247:*.pub=38;2;203;166;247:*.sig=38;2;203;166;247:*Makefile=1;38;2;166;227;161:*Dockerfile=1;38;2;137;220;235:*README*=1;38;2;249;226;175:*LICENSE*=38;2;147;153;178:*.gitignore=38;2;127;132;156:*.gitmodules=38;2;127;132;156'
fi

# eza: màu cho phần metadata (quyền, size, user, ngày, git...)
export EZA_COLORS="ur=249;226;175:uw=243;139;168:ux=166;227;161:ue=166;227;161:gr=249;226;175:gw=243;139;168:gx=166;227;161:tr=249;226;175:tw=243;139;168:tx=166;227;161:su=166;227;161:sf=166;227;161:xa=127;132;156:sn=166;227;161:sb=166;227;161:uu=249;226;175:un=116;199;236:gu=249;226;175:gn=116;199;236:da=147;153;178:ga=166;227;161:gm=249;226;175:gd=243;139;168:gv=203;166;247:gt=127;132;156:lc=243;139;168:lm=243;139;168:hd=1;186;194;222:bl=243;139;168:cc=243;139;168:xx=108;112;134"

alias ls='ls --color=auto'
if command -v eza >/dev/null 2>&1; then
  alias ls='eza --icons --group-directories-first'
  alias ll='eza -l --icons --group-directories-first --git'
  alias la='eza -la --icons --group-directories-first --git'
  alias lt='eza --tree --level=2 --icons'
else
  alias ll='ls -lh'
  alias la='ls -lAh'
fi

# ---------- grep / diff / ip / dmesg ----------
alias grep='grep --color=auto'
alias egrep='grep -E --color=auto'
alias fgrep='grep -F --color=auto'
alias diff='diff --color=auto'
alias ip='ip -color=auto'
alias dmesg='dmesg --color=always'
export GREP_COLORS='mt=1;243;139;168:fn=203;166;247:ln=166;227;161:bn=166;227;161:se=127;132;156'

# ---------- man / less có màu ----------
export LESS='-R --use-color'
export LESS_TERMCAP_mb=$'\e[1;38;2;243;139;168m'        # blink
export LESS_TERMCAP_md=$'\e[1;38;2;203;166;247m'      # bold (tiêu đề)
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_so=$'\e[1;38;2;49;50;68;48;2;249;226;175m'  # status / search
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_us=$'\e[38;2;166;227;161m'           # underline (tham số)
export LESS_TERMCAP_ue=$'\e[0m'

# ---------- fzf ----------
export FZF_DEFAULT_OPTS="\
--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 \
--color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
--color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
--color=selected-bg:#45475a --border=rounded"

# ---------- Plugins ----------
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#585b70'
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# zsh-syntax-highlighting: nên source SAU các plugin khác
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Catppuccin Mocha cho syntax highlighting
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[default]='fg=#cdd6f4'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#f38ba8'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#cba6f7'
ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=#a6e3a1,underline'
ZSH_HIGHLIGHT_STYLES[global-alias]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#a6e3a1,italic'
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#89dceb'
ZSH_HIGHLIGHT_STYLES[autodirectory]='fg=#fab387,italic'
ZSH_HIGHLIGHT_STYLES[path]='fg=#cdd6f4,underline'
ZSH_HIGHLIGHT_STYLES[path_pathseparator]='fg=#7f849c'
ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=#bac2de,underline'
ZSH_HIGHLIGHT_STYLES[path_prefix_pathseparator]='fg=#7f849c'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[history-expansion]='fg=#cba6f7'
ZSH_HIGHLIGHT_STYLES[command]='fg=#a6e3a1'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#89b4fa'
ZSH_HIGHLIGHT_STYLES[function]='fg=#94e2d5'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#94e2d5'
ZSH_HIGHLIGHT_STYLES[hashed-command]='fg=#a6e3a1'
ZSH_HIGHLIGHT_STYLES[command-substitution]='fg=#cdd6f4'
ZSH_HIGHLIGHT_STYLES[command-substitution-unquoted]='fg=#cdd6f4'
ZSH_HIGHLIGHT_STYLES[command-substitution-quoted]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]='fg=#fab387'
ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter-unquoted]='fg=#fab387'
ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter-quoted]='fg=#fab387'
ZSH_HIGHLIGHT_STYLES[process-substitution]='fg=#cdd6f4'
ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]='fg=#fab387'
ZSH_HIGHLIGHT_STYLES[arithmetic-expansion]='fg=#fab387'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#fab387'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#fab387'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=#cba6f7'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument-unclosed]='fg=#f38ba8'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument-delimiter]='fg=#fab387'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument-unclosed]='fg=#f38ba8'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument-unclosed]='fg=#f38ba8'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument-unclosed]='fg=#f38ba8'
ZSH_HIGHLIGHT_STYLES[rc-quote]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[assign]='fg=#cdd6f4'
ZSH_HIGHLIGHT_STYLES[named-fd]='fg=#cdd6f4'
ZSH_HIGHLIGHT_STYLES[numeric-fd]='fg=#cdd6f4'
ZSH_HIGHLIGHT_STYLES[redirection]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[comment]='fg=#6c7086,italic'
ZSH_HIGHLIGHT_STYLES[arg0]='fg=#a6e3a1'
ZSH_HIGHLIGHT_STYLES[bracket-error]='fg=#f38ba8'
ZSH_HIGHLIGHT_STYLES[bracket-level-1]='fg=#89b4fa'
ZSH_HIGHLIGHT_STYLES[bracket-level-2]='fg=#a6e3a1'
ZSH_HIGHLIGHT_STYLES[bracket-level-3]='fg=#fab387'
ZSH_HIGHLIGHT_STYLES[bracket-level-4]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[bracket-level-5]='fg=#94e2d5'
ZSH_HIGHLIGHT_STYLES[cursor-matchingbracket]='standout'

# ---------- Prompt ----------
eval "$(starship init zsh)"

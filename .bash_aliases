# .bash_aliases - Custom Git Shortcuts
# Cara pakai: copy file ini ke home directory (~/) 
# Lalu pastikan .bashrc memanggil file ini.

# --- Git Add & Status ---
alias gadd='git add .'
alias gstatus='git status'

# --- Git Branching ---
alias gbranch='git branch'
alias gcb='git checkout -b'
alias gco='git checkout'

# --- Git Commit ---
alias gcommit='git commit -m'

# --- Git Push & Pull ---
# Otomatis push/pull ke branch yang sedang aktif
alias gpush='git push origin $(git rev-parse --abbrev-ref HEAD)'
alias gpull='git pull origin $(git rev-parse --abbrev-ref HEAD)'

# --- Git Log ---
alias gl='git log --oneline --graph --decorate'

# --- Utility ---
alias reload='source ~/.bashrc && echo "✅ Config reloaded!"'

# --- Help Function ---
# Menampilkan daftar shortcut agar tidak lupa
ghelp() {
    echo -e "\n\033[1;32m🚀 Git Shortcut Help Area\033[0m"
    echo -e "---------------------------------------------------"
    echo -e "\033[1;34mgadd\033[0m      : git add ."
    echo -e "\033[1;34mgstatus\033[0m   : git status"
    echo -e "\033[1;34mgbranch\033[0m   : git branch"
    echo -e "\033[1;34mgcb\033[0m       : git checkout -b [nama]"
    echo -e "\033[1;34mgco\033[0m       : git checkout [nama]"
    echo -e "\033[1;34mgcommit\033[0m   : git commit -m [pesan]"
    echo -e "\033[1;34mgpush\033[0m     : git push origin (auto branch)"
    echo -e "\033[1;34mgpull\033[0m     : git pull origin (auto branch)"
    echo -e "\033[1;34mgl\033[0m        : git log visual"
    echo -e "---------------------------------------------------"
    echo -e "Ketik \033[1;33mreload\033[0m untuk refresh config."
}

# Alias agar bisa dipanggil dengan g--help
alias g--help='ghelp'
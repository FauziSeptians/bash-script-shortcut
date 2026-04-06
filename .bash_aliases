# .bash_aliases - Custom Git Shortcuts
# Cara pakai: copy file ini ke home directory (~/) 
# Lalu pastikan .bashrc memanggil file ini.

# Git Add & Status
alias gadd='git add .'
alias gstatus='git status'

# Git Branching
alias gbranch='git branch'
alias gcb='git checkout -b'
alias gco='git checkout'

# Git Commit
alias gcommit='git commit -m'

# Git Push & Pull
# Menggunakan command dinamis agar otomatis push ke branch yang sedang aktif
alias gpush='git push origin $(git rev-parse --abbrev-ref HEAD)'
alias gpull='git pull origin $(git rev-parse --abbrev-ref HEAD)'

# Git Log
alias gl='git log --oneline --graph --decorate'
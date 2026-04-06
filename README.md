# 🚀 Git Bash Shortcuts (Aliases)

Koleksi shortcut terminal Bash untuk mempercepat workflow Git. Tidak perlu lagi mengetik `git push origin [nama-branch]` yang panjang, cukup gunakan `gpush`.

---

## 📋 Daftar Perintah (Aliases)

Shortcut ini dirancang agar intuitif dan mudah diingat:

| Shortcut | Perintah Asli | Deskripsi |
| :--- | :--- | :--- |
| `gadd` | `git add .` | Stage semua perubahan file |
| `gstatus` | `git status` | Cek status repo (file yang berubah/staged) |
| `gbranch` | `git branch` | Lihat daftar semua branch |
| `gcb <nama>` | `git checkout -b <nama>` | Buat branch baru dan langsung pindah |
| `gco <nama>` | `git checkout <nama>` | Pindah ke branch yang sudah ada |
| `gcommit "msg"` | `git commit -m "msg"` | Commit perubahan dengan pesan |
| `gpush` | `git push origin $(git rev-parse --abbrev-ref HEAD)` | Push otomatis ke branch yang sedang aktif |
| `gpull` | `git pull origin $(git rev-parse --abbrev-ref HEAD)` | Pull otomatis dari branch yang sedang aktif |
| `gl` | `git log --oneline --graph --decorate` | Lihat riwayat commit secara visual (grafik) |
| `reload` | `source ~/.bashrc` | Reload config tanpa restart terminal |
| `ghelp` / `g--help` | — | Tampilkan daftar semua shortcut di terminal |

---

## ⚙️ Cara Instalasi (Agar Otomatis Aktif)

Ikuti langkah-langkah ini agar shortcut langsung aktif setiap kali kamu membuka terminal atau menyalakan laptop.

### 1. Masukkan Script ke `.bash_aliases`

Buka terminal, lalu buat/edit file `.bash_aliases` di folder home:

```bash
nano ~/.bash_aliases
```

Salin dan tempel alias-alias berikut ke dalam file tersebut:

```bash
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
```

Simpan file dengan menekan `Ctrl+O`, lalu keluar dengan `Ctrl+X`.

### 2. Konfigurasi Agar Load Otomatis

Pastikan file `.bashrc` memanggil `.bash_aliases`. Buka file `.bashrc`:

```bash
nano ~/.bashrc
```

Tambahkan kode berikut di baris paling bawah:

```bash
if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi
```

### 3. Terapkan Perubahan

Jalankan perintah berikut agar alias langsung aktif di sesi terminal saat ini tanpa perlu restart:

```bash
source ~/.bashrc
```

> 💡 Setelah instalasi, kamu bisa ketik `ghelp` atau `g--help` kapan saja di terminal untuk melihat daftar semua shortcut.

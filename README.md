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

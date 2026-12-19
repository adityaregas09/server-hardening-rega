# Automated Linux Server Hardening & Audit Script

Skrip otomasi berbasis Bash untuk mengamankan (*hardening*) dan mengaudit konfigurasi keamanan dasar pada server Linux (Ubuntu/Debian) *fresh install* secara modular, aman, dan terdokumentasi.

> **Disclaimer:** Proyek ini dibuat untuk keperluan edukasi, portofolio, dan pengujian pada *environment* lokal/berizin (VM). Selalu buat *snapshot* dan uji coba terlebih dahulu sebelum menerapkannya di server produksi.

---

## Fitur Utama
* **Pre-flight Validation & Auto-Backup:** Mengecek hak akses `root`, memvalidasi sintaks konfigurasi SSH (`sshd -t`) sebelum *restart*, dan membuat cadangan file asli otomatis.
* **SSH Hardening (`scripts/ssh-harden.sh`):** Menonaktifkan login `root`, menonaktifkan autentikasi *password* (memaksa penggunaan SSH Key), dan membatasi maksimal percobaan login (`MaxAuthTries 3`).
* **Firewall & Intrusion Prevention (`scripts/firewall-setup.sh`):** Mengatur **UFW** (*default deny incoming*, hanya membuka port OpenSSH) dan **Fail2ban** untuk memblokir IP yang melakukan percobaan *brute-force*.
* **Security Audit Reporter (`scripts/audit.sh`):** Mencetak laporan status keamanan berwarna (`[PASS]` / `[FAIL]`) untuk memudahkan verifikasi sebelum dan sesudah *hardening*.

---

## Cara Penggunaan

**Penting:** Pastikan sudah memasang SSH Key **(`ssh-copy-id`)** ke server sebelum menjalankan skrip agar tidak terkunci saat *PasswordAuthentication* dinonaktifkan.

### 1. Clone repositori
git clone [https://github.com/](https://github.com/)<username>/server-hardening-rega.git
**`cd server-hardening-rega`**

### 2. Beri izin eksekusi pada semua skrip
**`chmod +x scripts/*.sh`**

### 3. Jalankan audit awal (sebelum hardening)
**`sudo bash scripts/audit.sh`**

### 4. Jalankan proses hardening
**`sudo bash scripts/harden.sh`**

---

## Struktur Direktori
```text
server-hardening-rega/
├── README.md
├── LICENSE
├── scripts/
│   ├── harden.sh             # Skrip utama (menjalankan semua modul)
│   ├── ssh-harden.sh         # Modul pengamanan SSH
│   ├── firewall-setup.sh     # Modul konfigurasi UFW & Fail2ban
│   └── audit.sh              # Skrip audit (PASS / FAIL)
└── docs/
    ├── CHECKLIST.md          # Penjelasan teknis & write-up keamanan
    └── images/               # Dokumentasi tangkapan layar pengujian

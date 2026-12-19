# Security Hardening Checklist & Technical Write-Up

Dokumen ini menjelaskan latar belakang ancaman (*threat model*), keputusan teknis di balik setiap modul skrip, hasil pengujian, serta batasan proyek.

## 1. Threat Model (Masalah Awal)
Server Linux *fresh install* umumnya memiliki beberapa risiko bawaan:
* **Brute-force & Credential Stuffing:** Layanan SSH yang masih mengizinkan login `root` dan autentikasi berbasis *password* sangat rentan ditebak secara otomatis.
* **Attack Surface Terlalu Luas:** Tanpa *firewall* yang dikonfigurasi ketat, layanan tambahan atau port yang tidak sengaja terbuka bisa langsung diakses dari jaringan luar.
* **Kerentanan Paket:** Paket sistem yang belum diperbarui (*unpatched*) berisiko memiliki celah keamanan yang sudah diketahui publik (*known CVE*).

## 2. Keputusan Teknis (*Why*, bukan sekadar *What*)

| Aturan Keamanan | Implementasi | Alasan Teknis |
| :--- | :--- | :--- |
| **SSH Root Login Off** | `PermitRootLogin no` | Mencegah penyerang langsung menargetkan akun dengan hak akses tertinggi (`root`). |
| **SSH Key Only** | `PasswordAuthentication no` | Menutup risiko *brute-force password* dengan memaksa autentikasi kriptografis berbasis SSH Key. |
| **Batas Percobaan SSH** | `MaxAuthTries 3` | Membatasi jumlah tebakan autentikasi dalam satu koneksi SSH. |
| **Syntax Validation** | `sshd -t` sebelum *restart* | Mencegah layanan SSH gagal menyala (yang dapat mengunci akses admin) akibat kesalahan sintaks konfigurasi. |
| **Firewall Default Deny** | `ufw default deny incoming` | Menerapkan prinsip *least privilege* pada jaringan; hanya port `OpenSSH` yang diizinkan masuk. |
| **Intrusion Prevention** | `fail2ban` (`maxretry=3`, `bantime=1h`) | Memblokir IP secara otomatis selama 1 jam apabila gagal melakukan autentikasi SSH sebanyak 3 kali dalam 10 menit. |

## 3. Hasil Verifikasi & Pengujian
1. **Audit Skrip (`audit.sh`):** Seluruh indikator keamanan berubah dari `[FAIL]` menjadi `[PASS]` setelah eksekusi `harden.sh`.
2. **Pengujian Firewall (Nmap):** Saat layanan dummy dijalankan pada port `8080`, hasil pemindaian `nmap -Pn -p 22,8080 <IP_VM>` menunjukkan port `22/tcp` berstatus `open` dan `8080/tcp` berstatus `filtered`.
3. **Pengujian SSH:** Percobaan login menggunakan user `root` maupun opsi `-o PubkeyAuthentication=no` ditolak dengan pesan `Permission denied (publickey)`.

## 4. Keterbatasan & Pengembangan Selanjutnya (*Lessons Learned*)
* Saat ini skrip dioptimalkan untuk keluarga **Debian/Ubuntu** (berbasis `apt`).
* Belum mencakup pengerasan tingkat lanjut seperti konfigurasi *AppArmor/SELinux*, *auditd*, pemantauan integritas file (*AIDE*), atau *centralized logging*.
* Pengembangan berikutnya dapat menambahkan flag `--dry-run` dan dukungan untuk distro berbasis RHEL/Rocky Linux.

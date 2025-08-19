# 🖥️ Sistem Durumu ve Günlükler - Yeni Arayüz!

## 🎉 **Sistem Bilgileri Sekmesi Tamamen Yenilendi!**

Artık resimdeki gibi profesyonel bir **Sistem Durumu ve Günlükler** arayüzüne sahipsiniz!

## 🖼️ **Yeni Arayüz Düzeni:**

```
┌─────────────────────────────────────────────────────────────────┐
│                 🖥️ Sistem Durumu ve Günlükler                    │
├─────────────────────────────┬───────────────────────────────────┤
│     📊 Sistem Özeti         │        ⚡ Hızlı İşlemler          │
│  ┌─────────────────────────┐ │  ┌─────────────────────────────────┐ │
│  │ • Bilgisayar Adı        │ │  │ 👤 Kullanıcı   👥 Grup        │ │
│  │ • Çalışma Grubu/Domain  │ │  │    Yönetimi      Yönetimi     │ │
│  │ • İşletim Sistemi       │ │  │                               │ │
│  │ • Sürüm                 │ │  │ 📋 Olay        🔧 Hizmetler    │ │
│  │ • Mimari                │ │  │   Görüntüleyici               │ │
│  │ • Son Başlatma          │ │  │                               │ │
│  │ • Çalışma Süresi        │ │  │ 🌐 Ağ          📝 Kayıt       │ │
│  │ • Kullanıcı İstatistik  │ │  │   Bağlantıları    Defteri     │ │
│  └─────────────────────────┘ │  └─────────────────────────────────┘ │
└─────────────────────────────┴───────────────────────────────────┘
├─────────────────────────────────────────────────────────────────┤
│                    🔒 Son Güvenlik Olayları                     │
│  ┌─────────────────────────────────────────────────────────────┐ │
│  │ • Son 24 saatteki güvenlik olayları                        │ │
│  │ • Başarılı oturum açma olayları                            │ │
│  │ • Başarısız oturum açma denemeleri                         │ │
│  │ • Kullanıcı hesabı değişiklikleri                          │ │
│  │ • Zaman damgaları ve detaylar                              │ │
│  └─────────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────┘
```

## 🚀 **Yeni Özellikler:**

### 1️⃣ **Sistem Özeti Paneli:**
- **Bilgisayar Adı**: Sistem hostname
- **Çalışma Grubu/Domain**: Network yapılandırması  
- **İşletim Sistemi**: Windows sürümü
- **Mimari**: İşlemci mimarisi
- **Son Başlatma**: Sistem boot zamanı
- **Çalışma Süresi**: Uptime bilgisi
- **Kullanıcı İstatistikleri**: Toplam/aktif kullanıcı sayısı

### 2️⃣ **Hızlı İşlemler Paneli:**
- **👤 Kullanıcı Yönetimi**: `lusrmgr.msc` açar
- **👥 Grup Yönetimi**: Grup sekmesine geçer
- **📋 Olay Görüntüleyici**: `eventvwr.msc` açar
- **🔧 Hizmetler**: `services.msc` açar
- **🌐 Ağ Bağlantıları**: `ncpa.cpl` açar
- **📝 Kayıt Defteri**: `regedit.exe` açar (uyarı ile)

### 3️⃣ **Son Güvenlik Olayları:**
- **Event ID 4624**: Başarılı oturum açma olayları
- **Event ID 4625**: Başarısız oturum açma denemeleri
- **Event ID 4720**: Kullanıcı oluşturma olayları
- **Son 24 saat**: Gerçek zamanlı güvenlik izleme
- **Zaman Damgası**: Detaylı tarih/saat bilgisi

## 🎯 **Kullanım Senaryoları:**

### **Günlük Sistem Kontrolü:**
1. **Sistem Bilgileri** sekmesine gidin
2. **Yenile** butonlarına tıklayarak güncel bilgileri alın
3. Sistem özeti ve güvenlik olaylarını kontrol edin
4. Gerekirse hızlı işlemler ile diğer araçlara erişin

### **Güvenlik İzleme:**
1. **Son Güvenlik Olayları** bölümünü kontrol edin
2. Şüpheli oturum açma denemeleri varsa inceleyin
3. **Olay Görüntüleyici** ile detaya inin
4. Gerekirse güvenlik önlemleri alın

### **Hızlı Sistem Yönetimi:**
1. **Hızlı İşlemler** butonlarını kullanın
2. Doğrudan sistem araçlarına erişim sağlayın
3. **Kayıt Defteri** gibi kritik araçlar için uyarı alın
4. Sekme geçişi ile entegre çalışın

## ⚠️ **Güvenlik Uyarıları:**

### **Kayıt Defteri Erişimi:**
- Kayıt Defteri butonuna tıklanınca uyarı mesajı çıkar
- "Evet" demeniz halinde `regedit.exe` açılır
- **DİKKAT**: Yanlış değişiklik sistemi bozabilir

### **Güvenlik Olayları İnceleme:**
- Çok fazla başarısız oturum açma uyarı işareti
- Bilinmeyen kullanıcı isimleri şüphe uyandırmalı
- Gece saatleri aktivite dikkat çekici olabilir

## 🔧 **Teknik Detaylar:**

### **Sistem Bilgi Toplama:**
```powershell
# Sistem özeti
$computerInfo = Get-ComputerInfo
$os = Get-CimInstance Win32_OperatingSystem

# Kullanıcı istatistikleri  
$users = Get-LocalUser
$enabledUsers = Get-LocalUser | Where-Object { $_.Enabled -eq $true }

# Çalışma süresi
$uptime = (Get-Date) - $os.LastBootUpTime
```

### **Güvenlik Olayları Sorgulama:**
```powershell
# Son 24 saatteki olaylar
$startTime = (Get-Date).AddDays(-1)

# Başarılı oturum açma (Event ID 4624)
$logonEvents = Get-WinEvent -FilterHashtable @{
    LogName='Security'; 
    ID=4624; 
    StartTime=$startTime
} -MaxEvents 10

# Başarısız oturum açma (Event ID 4625)  
$failedEvents = Get-WinEvent -FilterHashtable @{
    LogName='Security';
    ID=4625;
    StartTime=$startTime  
} -MaxEvents 10
```

### **Hızlı İşlemler:**
```powershell
# Sistem araçlarını başlatma
Start-Process "lusrmgr.msc"    # Kullanıcı Yönetimi
Start-Process "eventvwr.msc"   # Olay Görüntüleyici  
Start-Process "services.msc"   # Hizmetler
Start-Process "ncpa.cpl"       # Ağ Bağlantıları
Start-Process "regedit.exe"    # Kayıt Defteri (uyarı ile)
```

## 📊 **Örnek Çıktılar:**

### **Sistem Özeti Örneği:**
```
SISTEM OZETI
===================
Bilgisayar Adi: SERVER01
Calisma Grubu/Domain: WORKGROUP
Isletim Sistemi: Windows Server 2022 Standard
Surum: 10.0.20348
Mimari: 64-bit
Son Baslama: 19.08.2025 09:46:30
Calisma Suresi: 0 gun, 1 saat, 35 dakika

KULLANICI ISTATISTIKLERI
========================
Toplam Kullanici: 8
Aktif Kullanici: 6
```

### **Güvenlik Olayları Örneği:**
```
SON 24 SAATTEKi GUVENLIK OLAYLARI
======================================
BASARILI OTURUM ACMA OLAYLARI:
19.08.2025 11:20:55 | Basarili Oturum Acma | Kullanici: Administrator
19.08.2025 10:15:22 | Basarili Oturum Acma | Kullanici: testuser

BASARISIZ OTURUM ACMA OLAYLARI:
19.08.2025 09:53:16 | Basarisiz Oturum Acma | Kullanici: guest

Son Guncelleme: 19.08.2025 11:21:06
```

## 🎉 **Avantajlar:**

### **Zaman Tasarrufu:**
- Tek ekranda sistem durumu
- Hızlı araç erişimi  
- Otomatik güvenlik izleme
- Entegre çalışma ortamı

### **Güvenlik:**
- Gerçek zamanlı güvenlik olayları
- Şüpheli aktivite tespit
- Kolay izleme ve raporlama
- Proaktif güvenlik yaklaşımı

### **Kullanım Kolaylığı:**
- Sade ve anlaşılır arayüz
- Tek tıkla araç erişimi
- Otomatik yenileme seçenekleri
- Türkçe kullanıcı deneyimi

---

## 🚀 **Kullanım Talimatları:**

```powershell
# Yeni sistem izleme arayüzü ile çalıştırma
.\user_gen.ps1

# Sistem Bilgileri sekmesine gidin
# Yenile butonları ile güncel verileri alın
# Hızlı işlemler ile sistem araçlarına erişin
# Güvenlik olaylarını düzenli kontrol edin
```

**Artık Windows Server sistem yönetimi çok daha profesyonel ve etkili!** 🎊

---

*Enhanced Windows Server User Management Tool v2.0 - System Monitor Dashboard Edition*
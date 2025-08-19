Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Rastgele şifre üretme fonksiyonu
function Generate-RandomPassword {
    param([int]$Length = 12)
    
    $uppercase = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    $lowercase = "abcdefghijklmnopqrstuvwxyz"
    $numbers = "0123456789"
    $symbols = "!@#$%^&*"
    
    $allChars = $uppercase + $lowercase + $numbers + $symbols
    
    # En az bir karakter her kategoriden olsun
    $password = ""
    $password += $uppercase[(Get-Random -Maximum $uppercase.Length)]
    $password += $lowercase[(Get-Random -Maximum $lowercase.Length)]
    $password += $numbers[(Get-Random -Maximum $numbers.Length)]
    $password += $symbols[(Get-Random -Maximum $symbols.Length)]
    
    # Kalan karakterleri rastgele ekle
    for ($i = 4; $i -lt $Length; $i++) {
        $password += $allChars[(Get-Random -Maximum $allChars.Length)]
    }
    
    # Şifreyi karıştır
    $passwordArray = $password.ToCharArray()
    for ($i = 0; $i -lt $passwordArray.Length; $i++) {
        $randomIndex = Get-Random -Maximum $passwordArray.Length
        $temp = $passwordArray[$i]
        $passwordArray[$i] = $passwordArray[$randomIndex]
        $passwordArray[$randomIndex] = $temp
    }
    
    return -join $passwordArray
}

# Modern renkler
$primaryColor = [System.Drawing.Color]::FromArgb(41, 128, 185)      # Modern mavi
$secondaryColor = [System.Drawing.Color]::FromArgb(52, 152, 219)    # Açık mavi
$successColor = [System.Drawing.Color]::FromArgb(39, 174, 96)       # Modern yeşil
$warningColor = [System.Drawing.Color]::FromArgb(230, 126, 34)      # Modern turuncu
$backgroundColor = [System.Drawing.Color]::FromArgb(236, 240, 241)  # Açık gri
$cardColor = [System.Drawing.Color]::White                          # Beyaz
$textColor = [System.Drawing.Color]::FromArgb(44, 62, 80)          # Koyu gri

# Ana form
$form = New-Object System.Windows.Forms.Form
$form.Text = "🖥️ Windows Server Kullanıcı Yönetimi"
$form.Size = New-Object System.Drawing.Size(900, 750)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedSingle"
$form.MaximizeBox = $false
$form.BackColor = $backgroundColor
$form.Font = New-Object System.Drawing.Font("Segoe UI", 10)

# Başlık paneli
$titlePanel = New-Object System.Windows.Forms.Panel
$titlePanel.Location = New-Object System.Drawing.Point(0, 0)
$titlePanel.Size = New-Object System.Drawing.Size(900, 60)
$titlePanel.BackColor = $primaryColor
$form.Controls.Add($titlePanel)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Location = New-Object System.Drawing.Point(20, 15)
$titleLabel.Size = New-Object System.Drawing.Size(500, 30)
$titleLabel.Text = "🖥️ Windows Server Kullanıcı Yönetimi"
$titleLabel.ForeColor = [System.Drawing.Color]::White
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titlePanel.Controls.Add($titleLabel)

# TabControl ekle
$tabControl = New-Object System.Windows.Forms.TabControl
$tabControl.Location = New-Object System.Drawing.Point(20, 80)
$tabControl.Size = New-Object System.Drawing.Size(850, 650)
$tabControl.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$form.Controls.Add($tabControl)

# Kullanıcı Oluştur sekmesi
$tabCreateUser = New-Object System.Windows.Forms.TabPage
$tabCreateUser.Text = "👤 Kullanıcı Oluştur"
$tabCreateUser.BackColor = $backgroundColor
$tabControl.TabPages.Add($tabCreateUser)

# Ana container panel (Kullanıcı Oluştur sekmesi için)
$mainPanel = New-Object System.Windows.Forms.Panel
$mainPanel.Location = New-Object System.Drawing.Point(10, 10)
$mainPanel.Size = New-Object System.Drawing.Size(820, 600)
$mainPanel.BackColor = $cardColor
$mainPanel.BorderStyle = "None"
$tabCreateUser.Controls.Add($mainPanel)

# Gölge efekti için border panel
$borderPanel = New-Object System.Windows.Forms.Panel
$borderPanel.Location = New-Object System.Drawing.Point(8, 8)
$borderPanel.Size = New-Object System.Drawing.Size(824, 604)
$borderPanel.BackColor = [System.Drawing.Color]::FromArgb(189, 195, 199)
$tabCreateUser.Controls.Add($borderPanel)
$borderPanel.SendToBack()

# Kullanıcı bilgileri bölümü
$userInfoLabel = New-Object System.Windows.Forms.Label
$userInfoLabel.Location = New-Object System.Drawing.Point(30, 20)
$userInfoLabel.Size = New-Object System.Drawing.Size(200, 25)
$userInfoLabel.Text = "📝 Kullanıcı Bilgileri"
$userInfoLabel.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$userInfoLabel.ForeColor = $textColor
$mainPanel.Controls.Add($userInfoLabel)

# Kullanıcı adı
$labelUsername = New-Object System.Windows.Forms.Label
$labelUsername.Location = New-Object System.Drawing.Point(50, 60)
$labelUsername.Size = New-Object System.Drawing.Size(120, 25)
$labelUsername.Text = "Kullanıcı Adı"
$labelUsername.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$labelUsername.ForeColor = $textColor
$mainPanel.Controls.Add($labelUsername)

$textUsername = New-Object System.Windows.Forms.TextBox
$textUsername.Location = New-Object System.Drawing.Point(180, 58)
$textUsername.Size = New-Object System.Drawing.Size(280, 30)
$textUsername.Font = New-Object System.Drawing.Font("Segoe UI", 11)
$textUsername.BorderStyle = "FixedSingle"
$mainPanel.Controls.Add($textUsername)

# Tam ad
$labelFullName = New-Object System.Windows.Forms.Label
$labelFullName.Location = New-Object System.Drawing.Point(50, 100)
$labelFullName.Size = New-Object System.Drawing.Size(120, 25)
$labelFullName.Text = "Tam Ad"
$labelFullName.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$labelFullName.ForeColor = $textColor
$mainPanel.Controls.Add($labelFullName)

$textFullName = New-Object System.Windows.Forms.TextBox
$textFullName.Location = New-Object System.Drawing.Point(180, 98)
$textFullName.Size = New-Object System.Drawing.Size(280, 30)
$textFullName.Font = New-Object System.Drawing.Font("Segoe UI", 11)
$textFullName.BorderStyle = "FixedSingle"
$mainPanel.Controls.Add($textFullName)

# Açıklama
$labelDescription = New-Object System.Windows.Forms.Label
$labelDescription.Location = New-Object System.Drawing.Point(50, 140)
$labelDescription.Size = New-Object System.Drawing.Size(120, 25)
$labelDescription.Text = "Açıklama"
$labelDescription.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$labelDescription.ForeColor = $textColor
$mainPanel.Controls.Add($labelDescription)

$textDescription = New-Object System.Windows.Forms.TextBox
$textDescription.Location = New-Object System.Drawing.Point(180, 138)
$textDescription.Size = New-Object System.Drawing.Size(280, 30)
$textDescription.Font = New-Object System.Drawing.Font("Segoe UI", 11)
$textDescription.BorderStyle = "FixedSingle"
$mainPanel.Controls.Add($textDescription)

# Şifre bölümü
$passwordLabel = New-Object System.Windows.Forms.Label
$passwordLabel.Location = New-Object System.Drawing.Point(30, 190)
$passwordLabel.Size = New-Object System.Drawing.Size(200, 25)
$passwordLabel.Text = "🔐 Şifre Ayarları"
$passwordLabel.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$passwordLabel.ForeColor = $textColor
$mainPanel.Controls.Add($passwordLabel)

# Şifre
$labelPassword = New-Object System.Windows.Forms.Label
$labelPassword.Location = New-Object System.Drawing.Point(50, 230)
$labelPassword.Size = New-Object System.Drawing.Size(120, 25)
$labelPassword.Text = "Şifre"
$labelPassword.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$labelPassword.ForeColor = $textColor
$mainPanel.Controls.Add($labelPassword)

$textPassword = New-Object System.Windows.Forms.TextBox
$textPassword.Location = New-Object System.Drawing.Point(180, 228)
$textPassword.Size = New-Object System.Drawing.Size(220, 30)
$textPassword.UseSystemPasswordChar = $true
$textPassword.Font = New-Object System.Drawing.Font("Segoe UI", 11)
$textPassword.BorderStyle = "FixedSingle"
$mainPanel.Controls.Add($textPassword)

# Rastgele şifre üret butonu - Modern tasarım
$buttonGeneratePassword = New-Object System.Windows.Forms.Button
$buttonGeneratePassword.Location = New-Object System.Drawing.Point(410, 225)
$buttonGeneratePassword.Size = New-Object System.Drawing.Size(160, 35)
$buttonGeneratePassword.Text = "🎲 Rastgele Üret"
$buttonGeneratePassword.BackColor = $secondaryColor
$buttonGeneratePassword.ForeColor = [System.Drawing.Color]::White
$buttonGeneratePassword.FlatStyle = "Flat"
$buttonGeneratePassword.FlatAppearance.BorderSize = 0
$buttonGeneratePassword.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$buttonGeneratePassword.Cursor = "Hand"
$buttonGeneratePassword.Add_Click({
    $randomPassword = Generate-RandomPassword -Length 12
    $textPassword.Text = $randomPassword
    $textShowPassword.Text = $randomPassword
})
$mainPanel.Controls.Add($buttonGeneratePassword)

# Şifreyi göster
$labelShowPassword = New-Object System.Windows.Forms.Label
$labelShowPassword.Location = New-Object System.Drawing.Point(50, 270)
$labelShowPassword.Size = New-Object System.Drawing.Size(120, 25)
$labelShowPassword.Text = "Şifre (Görünür)"
$labelShowPassword.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$labelShowPassword.ForeColor = $textColor
$mainPanel.Controls.Add($labelShowPassword)

$textShowPassword = New-Object System.Windows.Forms.TextBox
$textShowPassword.Location = New-Object System.Drawing.Point(180, 268)
$textShowPassword.Size = New-Object System.Drawing.Size(280, 30)
$textShowPassword.ReadOnly = $true
$textShowPassword.BackColor = [System.Drawing.Color]::FromArgb(247, 249, 250)
$textShowPassword.Font = New-Object System.Drawing.Font("Segoe UI", 11)
$textShowPassword.BorderStyle = "FixedSingle"
$mainPanel.Controls.Add($textShowPassword)

# Grup ayarları bölümü
$groupLabel = New-Object System.Windows.Forms.Label
$groupLabel.Location = New-Object System.Drawing.Point(30, 320)
$groupLabel.Size = New-Object System.Drawing.Size(200, 25)
$groupLabel.Text = "👥 Grup Üyelikleri"
$groupLabel.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$groupLabel.ForeColor = $textColor
$mainPanel.Controls.Add($groupLabel)

# Modern checkbox'lar
$checkboxAdmin = New-Object System.Windows.Forms.CheckBox
$checkboxAdmin.Location = New-Object System.Drawing.Point(50, 360)
$checkboxAdmin.Size = New-Object System.Drawing.Size(300, 25)
$checkboxAdmin.Text = "🛡️ Administrators grubuna ekle"
$checkboxAdmin.Checked = $true
$checkboxAdmin.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$checkboxAdmin.ForeColor = $textColor
$mainPanel.Controls.Add($checkboxAdmin)

$checkboxRemoteDesktop = New-Object System.Windows.Forms.CheckBox
$checkboxRemoteDesktop.Location = New-Object System.Drawing.Point(50, 385)
$checkboxRemoteDesktop.Size = New-Object System.Drawing.Size(350, 25)
$checkboxRemoteDesktop.Text = "🖥️ Remote Desktop Users grubuna ekle"
$checkboxRemoteDesktop.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$checkboxRemoteDesktop.ForeColor = $textColor
$mainPanel.Controls.Add($checkboxRemoteDesktop)

$checkboxPasswordNeverExpires = New-Object System.Windows.Forms.CheckBox
$checkboxPasswordNeverExpires.Location = New-Object System.Drawing.Point(50, 410)
$checkboxPasswordNeverExpires.Size = New-Object System.Drawing.Size(280, 25)
$checkboxPasswordNeverExpires.Text = "⏰ Şifre asla sona ermesin"
$checkboxPasswordNeverExpires.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$checkboxPasswordNeverExpires.ForeColor = $textColor
$mainPanel.Controls.Add($checkboxPasswordNeverExpires)

# Sonuç paneli
$resultPanel = New-Object System.Windows.Forms.Panel
$resultPanel.Location = New-Object System.Drawing.Point(20, 450)
$resultPanel.Size = New-Object System.Drawing.Size(660, 100)
$resultPanel.BackColor = [System.Drawing.Color]::FromArgb(250, 250, 250)
$resultPanel.BorderStyle = "FixedSingle"
$mainPanel.Controls.Add($resultPanel)

$labelResult = New-Object System.Windows.Forms.Label
$labelResult.Location = New-Object System.Drawing.Point(10, 5)
$labelResult.Size = New-Object System.Drawing.Size(150, 25)
$labelResult.Text = "📋 İşlem Sonucu"
$labelResult.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$labelResult.ForeColor = $textColor
$resultPanel.Controls.Add($labelResult)

$textResult = New-Object System.Windows.Forms.TextBox
$textResult.Location = New-Object System.Drawing.Point(10, 30)
$textResult.Size = New-Object System.Drawing.Size(640, 60)
$textResult.Multiline = $true
$textResult.ReadOnly = $true
$textResult.ScrollBars = "Vertical"
$textResult.BackColor = [System.Drawing.Color]::White
$textResult.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$textResult.BorderStyle = "None"
$resultPanel.Controls.Add($textResult)

# Modern butonlar için panel
$buttonPanel = New-Object System.Windows.Forms.Panel
$buttonPanel.Location = New-Object System.Drawing.Point(250, 560)
$buttonPanel.Size = New-Object System.Drawing.Size(350, 50)
$buttonPanel.BackColor = $cardColor
$mainPanel.Controls.Add($buttonPanel)

# Kullanıcı oluştur butonu - Modern tasarım
$buttonCreateUser = New-Object System.Windows.Forms.Button
$buttonCreateUser.Location = New-Object System.Drawing.Point(0, 10)
$buttonCreateUser.Size = New-Object System.Drawing.Size(150, 40)
$buttonCreateUser.Text = "✅ Kullanıcı Oluştur"
$buttonCreateUser.BackColor = $successColor
$buttonCreateUser.ForeColor = [System.Drawing.Color]::White
$buttonCreateUser.FlatStyle = "Flat"
$buttonCreateUser.FlatAppearance.BorderSize = 0
$buttonCreateUser.Font = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
$buttonCreateUser.Cursor = "Hand"
$buttonCreateUser.Add_Click({
    try {
        # Gerekli alanların dolu olup olmadığını kontrol et
        if ([string]::IsNullOrWhiteSpace($textUsername.Text)) {
            $textResult.Text = "❌ Hata: Kullanıcı adı boş olamaz!"
            $textResult.ForeColor = [System.Drawing.Color]::Red
            return
        }
        
        if ([string]::IsNullOrWhiteSpace($textPassword.Text)) {
            $textResult.Text = "❌ Hata: Şifre boş olamaz!"
            $textResult.ForeColor = [System.Drawing.Color]::Red
            return
        }
        
        $username = $textUsername.Text.Trim()
        $fullName = $textFullName.Text.Trim()
        $description = $textDescription.Text.Trim()
        $password = $textPassword.Text
        
        # Şifreyi SecureString'e çevir
        $securePassword = ConvertTo-SecureString $password -AsPlainText -Force
        
        # Kullanıcı oluştur
        $userParams = @{
            Name = $username
            Password = $securePassword
            AccountNeverExpires = $true
        }
        
        if (![string]::IsNullOrWhiteSpace($fullName)) {
            $userParams.FullName = $fullName
        }
        
        if (![string]::IsNullOrWhiteSpace($description)) {
            $userParams.Description = $description
        }
        
        if ($checkboxPasswordNeverExpires.Checked) {
            $userParams.PasswordNeverExpires = $true
        }
        
        New-LocalUser @userParams
        
        # Kullanıcıyı etkinleştir (varsayılan olarak etkin olması gerekir ama emin olmak için)
        try {
            Enable-LocalUser -Name $username -ErrorAction SilentlyContinue
        } catch { }
        
        $result = "✅ Kullanıcı '$username' başarıyla oluşturuldu!`n`n"
        
        # Grup üyelikleri
        if ($checkboxAdmin.Checked) {
            Add-LocalGroupMember -Group "Administrators" -Member $username
            $result += "🛡️ Administrators grubuna eklendi`n"
        }
        
        if ($checkboxRemoteDesktop.Checked) {
            Add-LocalGroupMember -Group "Remote Desktop Users" -Member $username
            $result += "🖥️ Remote Desktop Users grubuna eklendi`n"
        }
        
        $result += "`n📋 Kullanıcı Bilgileri:`n"
        $result += "👤 Kullanıcı Adı: $username`n"
        $result += "🔐 Şifre: $password`n"
        if (![string]::IsNullOrWhiteSpace($fullName)) {
            $result += "📝 Tam Ad: $fullName`n"
        }
        if (![string]::IsNullOrWhiteSpace($description)) {
            $result += "💬 Açıklama: $description`n"
        }
        
        $textResult.Text = $result
        $textResult.ForeColor = $successColor
        
    } catch {
        $textResult.Text = "❌ Hata: " + $_.Exception.Message
        $textResult.ForeColor = [System.Drawing.Color]::Red
    }
})
$buttonPanel.Controls.Add($buttonCreateUser)

# Temizle butonu - Modern tasarım
$buttonClear = New-Object System.Windows.Forms.Button
$buttonClear.Location = New-Object System.Drawing.Point(170, 10)
$buttonClear.Size = New-Object System.Drawing.Size(120, 40)
$buttonClear.Text = "🧹 Temizle"
$buttonClear.BackColor = $warningColor
$buttonClear.ForeColor = [System.Drawing.Color]::White
$buttonClear.FlatStyle = "Flat"
$buttonClear.FlatAppearance.BorderSize = 0
$buttonClear.Font = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
$buttonClear.Cursor = "Hand"
$buttonClear.Add_Click({
    $textUsername.Text = ""
    $textFullName.Text = ""
    $textDescription.Text = ""
    $textPassword.Text = ""
    $textShowPassword.Text = ""
    $textResult.Text = ""
    $checkboxAdmin.Checked = $true
    $checkboxRemoteDesktop.Checked = $false
    $checkboxPasswordNeverExpires.Checked = $false
    $textResult.ForeColor = [System.Drawing.Color]::Black
})
$buttonPanel.Controls.Add($buttonClear)

# Modern hover efektleri
$buttonCreateUser.Add_MouseEnter({
    $buttonCreateUser.BackColor = [System.Drawing.Color]::FromArgb(35, 155, 86)
})
$buttonCreateUser.Add_MouseLeave({
    $buttonCreateUser.BackColor = $successColor
})

$buttonClear.Add_MouseEnter({
    $buttonClear.BackColor = [System.Drawing.Color]::FromArgb(211, 116, 31)
})
$buttonClear.Add_MouseLeave({
    $buttonClear.BackColor = $warningColor
})

$buttonGeneratePassword.Add_MouseEnter({
    $buttonGeneratePassword.BackColor = [System.Drawing.Color]::FromArgb(46, 134, 193)
})
$buttonGeneratePassword.Add_MouseLeave({
    $buttonGeneratePassword.BackColor = $secondaryColor
})

# Kullanıcı Yönetimi sekmesi
$tabManageUsers = New-Object System.Windows.Forms.TabPage
$tabManageUsers.Text = "👥 Kullanıcı Yönetimi"
$tabManageUsers.BackColor = $backgroundColor
$tabControl.TabPages.Add($tabManageUsers)

# Kullanıcı listesi için panel
$userListPanel = New-Object System.Windows.Forms.Panel
$userListPanel.Location = New-Object System.Drawing.Point(20, 20)
$userListPanel.Size = New-Object System.Drawing.Size(800, 580)
$userListPanel.BackColor = $cardColor
$userListPanel.BorderStyle = "FixedSingle"
$tabManageUsers.Controls.Add($userListPanel)

# Kullanıcı listesi başlık
$userListTitle = New-Object System.Windows.Forms.Label
$userListTitle.Location = New-Object System.Drawing.Point(20, 15)
$userListTitle.Size = New-Object System.Drawing.Size(300, 30)
$userListTitle.Text = "👥 Sistem Kullanıcıları"
$userListTitle.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
$userListTitle.ForeColor = $textColor
$userListPanel.Controls.Add($userListTitle)

# Yenile butonu
$buttonRefreshUsers = New-Object System.Windows.Forms.Button
$buttonRefreshUsers.Location = New-Object System.Drawing.Point(680, 12)
$buttonRefreshUsers.Size = New-Object System.Drawing.Size(100, 35)
$buttonRefreshUsers.Text = "🔄 Yenile"
$buttonRefreshUsers.BackColor = $secondaryColor
$buttonRefreshUsers.ForeColor = [System.Drawing.Color]::White
$buttonRefreshUsers.FlatStyle = "Flat"
$buttonRefreshUsers.FlatAppearance.BorderSize = 0
$buttonRefreshUsers.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$buttonRefreshUsers.Cursor = "Hand"
$userListPanel.Controls.Add($buttonRefreshUsers)

# DataGridView için kullanıcı listesi
$dataGridUsers = New-Object System.Windows.Forms.DataGridView
$dataGridUsers.Location = New-Object System.Drawing.Point(20, 60)
$dataGridUsers.Size = New-Object System.Drawing.Size(760, 400)
$dataGridUsers.AllowUserToAddRows = $false
$dataGridUsers.AllowUserToDeleteRows = $false
$dataGridUsers.ReadOnly = $true
$dataGridUsers.SelectionMode = "FullRowSelect"
$dataGridUsers.MultiSelect = $false
$dataGridUsers.BackgroundColor = [System.Drawing.Color]::White
$dataGridUsers.BorderStyle = "None"
$dataGridUsers.ColumnHeadersHeightSizeMode = "AutoSize"
$dataGridUsers.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$userListPanel.Controls.Add($dataGridUsers)

# Kullanıcı işlemleri butonları
$userActionPanel = New-Object System.Windows.Forms.Panel
$userActionPanel.Location = New-Object System.Drawing.Point(20, 480)
$userActionPanel.Size = New-Object System.Drawing.Size(760, 80)
$userActionPanel.BackColor = $cardColor
$userListPanel.Controls.Add($userActionPanel)

# Kullanıcı sil butonu
$buttonDeleteUser = New-Object System.Windows.Forms.Button
$buttonDeleteUser.Location = New-Object System.Drawing.Point(10, 10)
$buttonDeleteUser.Size = New-Object System.Drawing.Size(140, 35)
$buttonDeleteUser.Text = "🗑️ Kullanıcı Sil"
$buttonDeleteUser.BackColor = [System.Drawing.Color]::FromArgb(231, 76, 60)
$buttonDeleteUser.ForeColor = [System.Drawing.Color]::White
$buttonDeleteUser.FlatStyle = "Flat"
$buttonDeleteUser.FlatAppearance.BorderSize = 0
$buttonDeleteUser.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$buttonDeleteUser.Cursor = "Hand"
$buttonDeleteUser.Enabled = $false
$userActionPanel.Controls.Add($buttonDeleteUser)

# Kullanıcı düzenle butonu
$buttonEditUser = New-Object System.Windows.Forms.Button
$buttonEditUser.Location = New-Object System.Drawing.Point(160, 10)
$buttonEditUser.Size = New-Object System.Drawing.Size(140, 35)
$buttonEditUser.Text = "✏️ Kullanıcı Düzenle"
$buttonEditUser.BackColor = $warningColor
$buttonEditUser.ForeColor = [System.Drawing.Color]::White
$buttonEditUser.FlatStyle = "Flat"
$buttonEditUser.FlatAppearance.BorderSize = 0
$buttonEditUser.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$buttonEditUser.Cursor = "Hand"
$buttonEditUser.Enabled = $false
$userActionPanel.Controls.Add($buttonEditUser)

# Şifre sıfırla butonu
$buttonResetPassword = New-Object System.Windows.Forms.Button
$buttonResetPassword.Location = New-Object System.Drawing.Point(310, 10)
$buttonResetPassword.Size = New-Object System.Drawing.Size(140, 35)
$buttonResetPassword.Text = "🔐 Şifre Sıfırla"
$buttonResetPassword.BackColor = $primaryColor
$buttonResetPassword.ForeColor = [System.Drawing.Color]::White
$buttonResetPassword.FlatStyle = "Flat"
$buttonResetPassword.FlatAppearance.BorderSize = 0
$buttonResetPassword.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$buttonResetPassword.Cursor = "Hand"
$buttonResetPassword.Enabled = $false
$userActionPanel.Controls.Add($buttonResetPassword)

# Aktif/Pasif durumu değiştir butonu
$buttonToggleUser = New-Object System.Windows.Forms.Button
$buttonToggleUser.Location = New-Object System.Drawing.Point(460, 10)
$buttonToggleUser.Size = New-Object System.Drawing.Size(140, 35)
$buttonToggleUser.Text = "🔄 Durum Değiştir"
$buttonToggleUser.BackColor = $successColor
$buttonToggleUser.ForeColor = [System.Drawing.Color]::White
$buttonToggleUser.FlatStyle = "Flat"
$buttonToggleUser.FlatAppearance.BorderSize = 0
$buttonToggleUser.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$buttonToggleUser.Cursor = "Hand"
$buttonToggleUser.Enabled = $false
$userActionPanel.Controls.Add($buttonToggleUser)

# Kullanıcıları yükleme fonksiyonu
function Load-Users {
    try {
        $dataGridUsers.Rows.Clear()
        $dataGridUsers.Columns.Clear()
        
        # Kolonları ekle
        $dataGridUsers.Columns.Add("Name", "Kullanıcı Adı") | Out-Null
        $dataGridUsers.Columns.Add("FullName", "Tam Ad") | Out-Null
        $dataGridUsers.Columns.Add("Description", "Açıklama") | Out-Null
        $dataGridUsers.Columns.Add("Enabled", "Durum") | Out-Null
        $dataGridUsers.Columns.Add("LastLogon", "Son Giriş") | Out-Null
        $dataGridUsers.Columns.Add("PasswordExpires", "Şifre Süresi") | Out-Null
        
        # Kolon genişlikleri
        $dataGridUsers.Columns[0].Width = 120
        $dataGridUsers.Columns[1].Width = 150
        $dataGridUsers.Columns[2].Width = 200
        $dataGridUsers.Columns[3].Width = 80
        $dataGridUsers.Columns[4].Width = 120
        $dataGridUsers.Columns[5].Width = 100
        
        # Yerel kullanıcıları al
        $users = Get-LocalUser | Where-Object { $_.Name -notlike "Guest" -and $_.Name -notlike "DefaultAccount" -and $_.Name -notlike "WDAGUtilityAccount" }
        
        foreach ($user in $users) {
            $status = if ($user.Enabled) { "Aktif" } else { "Pasif" }
            $lastLogon = if ($user.LastLogon) { $user.LastLogon.ToString("dd.MM.yyyy HH:mm") } else { "Hiç giriş yapmadı" }
            $passwordExpires = if ($user.PasswordExpires) { $user.PasswordExpires.ToString("dd.MM.yyyy") } else { "Asla" }
            
            $dataGridUsers.Rows.Add($user.Name, $user.FullName, $user.Description, $status, $lastLogon, $passwordExpires) | Out-Null
        }
        
        $userListTitle.Text = "👥 Sistem Kullanıcıları ($($users.Count) kullanıcı)"
        
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Kullanıcı listesi yüklenirken hata oluştu: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
    }
}

# DataGrid seçim değiştiğinde butonları etkinleştir
$dataGridUsers.Add_SelectionChanged({
    $hasSelection = $dataGridUsers.SelectedRows.Count -gt 0
    $buttonDeleteUser.Enabled = $hasSelection
    $buttonEditUser.Enabled = $hasSelection
    $buttonResetPassword.Enabled = $hasSelection
    $buttonToggleUser.Enabled = $hasSelection
})

# Yenile butonu tıklama olayı
$buttonRefreshUsers.Add_Click({
    Load-Users
})

# Kullanıcı silme işlemi
$buttonDeleteUser.Add_Click({
    if ($dataGridUsers.SelectedRows.Count -eq 0) { return }
    
    $selectedUser = $dataGridUsers.SelectedRows[0].Cells[0].Value
    $result = [System.Windows.Forms.MessageBox]::Show("'$selectedUser' kullanıcısını silmek istediğinizden emin misiniz?", "Kullanıcı Sil", [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
    
    if ($result -eq [System.Windows.Forms.DialogResult]::Yes) {
        try {
            Remove-LocalUser -Name $selectedUser
            [System.Windows.Forms.MessageBox]::Show("Kullanıcı '$selectedUser' başarıyla silindi.", "Başarılı", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
            Load-Users
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Kullanıcı silinirken hata oluştu: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        }
    }
})

# Kullanıcı durumu değiştirme işlemi
$buttonToggleUser.Add_Click({
    if ($dataGridUsers.SelectedRows.Count -eq 0) { return }
    
    $selectedUser = $dataGridUsers.SelectedRows[0].Cells[0].Value
    $currentStatus = $dataGridUsers.SelectedRows[0].Cells[3].Value
    
    try {
        if ($currentStatus -eq "Aktif") {
            Disable-LocalUser -Name $selectedUser
            [System.Windows.Forms.MessageBox]::Show("Kullanıcı '$selectedUser' devre dışı bırakıldı.", "Başarılı", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
        } else {
            Enable-LocalUser -Name $selectedUser
            [System.Windows.Forms.MessageBox]::Show("Kullanıcı '$selectedUser' etkinleştirildi.", "Başarılı", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
        }
        Load-Users
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Kullanıcı durumu değiştirilirken hata oluştu: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
    }
})

# Şifre sıfırlama işlemi
$buttonResetPassword.Add_Click({
    if ($dataGridUsers.SelectedRows.Count -eq 0) { return }
    
    $selectedUser = $dataGridUsers.SelectedRows[0].Cells[0].Value
    
    # Şifre sıfırlama dialog'u
    $passwordForm = New-Object System.Windows.Forms.Form
    $passwordForm.Text = "Şifre Sıfırla - $selectedUser"
    $passwordForm.Size = New-Object System.Drawing.Size(400, 200)
    $passwordForm.StartPosition = "CenterParent"
    $passwordForm.FormBorderStyle = "FixedDialog"
    $passwordForm.MaximizeBox = $false
    $passwordForm.MinimizeBox = $false
    $passwordForm.BackColor = $backgroundColor
    
    $lblNewPassword = New-Object System.Windows.Forms.Label
    $lblNewPassword.Location = New-Object System.Drawing.Point(20, 30)
    $lblNewPassword.Size = New-Object System.Drawing.Size(100, 23)
    $lblNewPassword.Text = "Yeni Şifre:"
    $passwordForm.Controls.Add($lblNewPassword)
    
    $txtNewPassword = New-Object System.Windows.Forms.TextBox
    $txtNewPassword.Location = New-Object System.Drawing.Point(120, 28)
    $txtNewPassword.Size = New-Object System.Drawing.Size(220, 23)
    $txtNewPassword.UseSystemPasswordChar = $true
    $passwordForm.Controls.Add($txtNewPassword)
    
    $btnGenerateNewPassword = New-Object System.Windows.Forms.Button
    $btnGenerateNewPassword.Location = New-Object System.Drawing.Point(350, 27)
    $btnGenerateNewPassword.Size = New-Object System.Drawing.Size(25, 25)
    $btnGenerateNewPassword.Text = "🎲"
    $btnGenerateNewPassword.BackColor = $secondaryColor
    $btnGenerateNewPassword.ForeColor = [System.Drawing.Color]::White
    $btnGenerateNewPassword.FlatStyle = "Flat"
    $btnGenerateNewPassword.Add_Click({
        $newRandomPassword = Generate-RandomPassword -Length 12
        $txtNewPassword.Text = $newRandomPassword
    })
    $passwordForm.Controls.Add($btnGenerateNewPassword)
    
    $btnOkPassword = New-Object System.Windows.Forms.Button
    $btnOkPassword.Location = New-Object System.Drawing.Point(200, 120)
    $btnOkPassword.Size = New-Object System.Drawing.Size(80, 30)
    $btnOkPassword.Text = "Tamam"
    $btnOkPassword.BackColor = $successColor
    $btnOkPassword.ForeColor = [System.Drawing.Color]::White
    $btnOkPassword.FlatStyle = "Flat"
    $btnOkPassword.DialogResult = [System.Windows.Forms.DialogResult]::OK
    $passwordForm.Controls.Add($btnOkPassword)
    
    $btnCancelPassword = New-Object System.Windows.Forms.Button
    $btnCancelPassword.Location = New-Object System.Drawing.Point(290, 120)
    $btnCancelPassword.Size = New-Object System.Drawing.Size(80, 30)
    $btnCancelPassword.Text = "İptal"
    $btnCancelPassword.BackColor = [System.Drawing.Color]::FromArgb(231, 76, 60)
    $btnCancelPassword.ForeColor = [System.Drawing.Color]::White
    $btnCancelPassword.FlatStyle = "Flat"
    $btnCancelPassword.DialogResult = [System.Windows.Forms.DialogResult]::Cancel
    $passwordForm.Controls.Add($btnCancelPassword)
    
    if ($passwordForm.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        if (![string]::IsNullOrWhiteSpace($txtNewPassword.Text)) {
            try {
                $secureNewPassword = ConvertTo-SecureString $txtNewPassword.Text -AsPlainText -Force
                Set-LocalUser -Name $selectedUser -Password $secureNewPassword
                [System.Windows.Forms.MessageBox]::Show("Kullanıcı '$selectedUser' şifresi başarıyla değiştirildi.", "Başarılı", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Şifre değiştirilirken hata oluştu: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
            }
        } else {
            [System.Windows.Forms.MessageBox]::Show("Şifre boş olamaz!", "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning)
        }
    }
})

# Kullanıcı düzenleme işlemi
$buttonEditUser.Add_Click({
    if ($dataGridUsers.SelectedRows.Count -eq 0) { return }
    
    $selectedUser = $dataGridUsers.SelectedRows[0].Cells[0].Value
    $currentUser = Get-LocalUser -Name $selectedUser
    
    # Kullanıcı düzenleme dialog'u
    $editForm = New-Object System.Windows.Forms.Form
    $editForm.Text = "Kullanıcı Düzenle - $selectedUser"
    $editForm.Size = New-Object System.Drawing.Size(500, 350)
    $editForm.StartPosition = "CenterParent"
    $editForm.FormBorderStyle = "FixedDialog"
    $editForm.MaximizeBox = $false
    $editForm.MinimizeBox = $false
    $editForm.BackColor = $backgroundColor
    
    # Tam Ad
    $lblEditFullName = New-Object System.Windows.Forms.Label
    $lblEditFullName.Location = New-Object System.Drawing.Point(20, 30)
    $lblEditFullName.Size = New-Object System.Drawing.Size(100, 23)
    $lblEditFullName.Text = "Tam Ad:"
    $editForm.Controls.Add($lblEditFullName)
    
    $txtEditFullName = New-Object System.Windows.Forms.TextBox
    $txtEditFullName.Location = New-Object System.Drawing.Point(130, 28)
    $txtEditFullName.Size = New-Object System.Drawing.Size(320, 23)
    $txtEditFullName.Text = $currentUser.FullName
    $editForm.Controls.Add($txtEditFullName)
    
    # Açıklama
    $lblEditDescription = New-Object System.Windows.Forms.Label
    $lblEditDescription.Location = New-Object System.Drawing.Point(20, 70)
    $lblEditDescription.Size = New-Object System.Drawing.Size(100, 23)
    $lblEditDescription.Text = "Açıklama:"
    $editForm.Controls.Add($lblEditDescription)
    
    $txtEditDescription = New-Object System.Windows.Forms.TextBox
    $txtEditDescription.Location = New-Object System.Drawing.Point(130, 68)
    $txtEditDescription.Size = New-Object System.Drawing.Size(320, 60)
    $txtEditDescription.Multiline = $true
    $txtEditDescription.Text = $currentUser.Description
    $editForm.Controls.Add($txtEditDescription)
    
    # Grup üyelikleri
    $lblGroups = New-Object System.Windows.Forms.Label
    $lblGroups.Location = New-Object System.Drawing.Point(20, 150)
    $lblGroups.Size = New-Object System.Drawing.Size(100, 23)
    $lblGroups.Text = "Grup Üyelikleri:"
    $editForm.Controls.Add($lblGroups)
    
    $chkEditAdmin = New-Object System.Windows.Forms.CheckBox
    $chkEditAdmin.Location = New-Object System.Drawing.Point(130, 150)
    $chkEditAdmin.Size = New-Object System.Drawing.Size(200, 25)
    $chkEditAdmin.Text = "Administrators"
    try {
        $chkEditAdmin.Checked = (Get-LocalGroupMember -Group "Administrators" | Where-Object { $_.Name -like "*$selectedUser" }) -ne $null
    } catch { $chkEditAdmin.Checked = $false }
    $editForm.Controls.Add($chkEditAdmin)
    
    $chkEditRDP = New-Object System.Windows.Forms.CheckBox
    $chkEditRDP.Location = New-Object System.Drawing.Point(130, 180)
    $chkEditRDP.Size = New-Object System.Drawing.Size(200, 25)
    $chkEditRDP.Text = "Remote Desktop Users"
    try {
        $chkEditRDP.Checked = (Get-LocalGroupMember -Group "Remote Desktop Users" | Where-Object { $_.Name -like "*$selectedUser" }) -ne $null
    } catch { $chkEditRDP.Checked = $false }
    $editForm.Controls.Add($chkEditRDP)
    
    # Şifre asla sona ermesin
    $chkEditPasswordNeverExpires = New-Object System.Windows.Forms.CheckBox
    $chkEditPasswordNeverExpires.Location = New-Object System.Drawing.Point(130, 210)
    $chkEditPasswordNeverExpires.Size = New-Object System.Drawing.Size(200, 25)
    $chkEditPasswordNeverExpires.Text = "Şifre asla sona ermesin"
    $chkEditPasswordNeverExpires.Checked = $currentUser.PasswordNeverExpires
    $editForm.Controls.Add($chkEditPasswordNeverExpires)
    
    # Butonlar
    $btnOkEdit = New-Object System.Windows.Forms.Button
    $btnOkEdit.Location = New-Object System.Drawing.Point(270, 260)
    $btnOkEdit.Size = New-Object System.Drawing.Size(80, 35)
    $btnOkEdit.Text = "Kaydet"
    $btnOkEdit.BackColor = $successColor
    $btnOkEdit.ForeColor = [System.Drawing.Color]::White
    $btnOkEdit.FlatStyle = "Flat"
    $btnOkEdit.DialogResult = [System.Windows.Forms.DialogResult]::OK
    $editForm.Controls.Add($btnOkEdit)
    
    $btnCancelEdit = New-Object System.Windows.Forms.Button
    $btnCancelEdit.Location = New-Object System.Drawing.Point(360, 260)
    $btnCancelEdit.Size = New-Object System.Drawing.Size(80, 35)
    $btnCancelEdit.Text = "İptal"
    $btnCancelEdit.BackColor = [System.Drawing.Color]::FromArgb(231, 76, 60)
    $btnCancelEdit.ForeColor = [System.Drawing.Color]::White
    $btnCancelEdit.FlatStyle = "Flat"
    $btnCancelEdit.DialogResult = [System.Windows.Forms.DialogResult]::Cancel
    $editForm.Controls.Add($btnCancelEdit)
    
    if ($editForm.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        try {
            # Kullanıcı bilgilerini güncelle
            $updateParams = @{}
            
            if ($txtEditFullName.Text -ne $currentUser.FullName) {
                $updateParams.FullName = $txtEditFullName.Text
            }
            
            if ($txtEditDescription.Text -ne $currentUser.Description) {
                $updateParams.Description = $txtEditDescription.Text
            }
            
            if ($chkEditPasswordNeverExpires.Checked -ne $currentUser.PasswordNeverExpires) {
                $updateParams.PasswordNeverExpires = $chkEditPasswordNeverExpires.Checked
            }
            
            if ($updateParams.Count -gt 0) {
                Set-LocalUser -Name $selectedUser @updateParams
            }
            
            # Grup üyeliklerini güncelle
            $currentAdminMember = $null
            $currentRDPMember = $null
            try { $currentAdminMember = Get-LocalGroupMember -Group "Administrators" | Where-Object { $_.Name -like "*$selectedUser" } } catch { }
            try { $currentRDPMember = Get-LocalGroupMember -Group "Remote Desktop Users" | Where-Object { $_.Name -like "*$selectedUser" } } catch { }
            
            # Administrators grubu
            if ($chkEditAdmin.Checked -and !$currentAdminMember) {
                Add-LocalGroupMember -Group "Administrators" -Member $selectedUser
            } elseif (!$chkEditAdmin.Checked -and $currentAdminMember) {
                Remove-LocalGroupMember -Group "Administrators" -Member $selectedUser -Confirm:$false
            }
            
            # Remote Desktop Users grubu
            if ($chkEditRDP.Checked -and !$currentRDPMember) {
                Add-LocalGroupMember -Group "Remote Desktop Users" -Member $selectedUser
            } elseif (!$chkEditRDP.Checked -and $currentRDPMember) {
                Remove-LocalGroupMember -Group "Remote Desktop Users" -Member $selectedUser -Confirm:$false
            }
            
            [System.Windows.Forms.MessageBox]::Show("Kullanıcı '$selectedUser' başarıyla güncellendi.", "Başarılı", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
            Load-Users
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Kullanıcı güncellenirken hata oluştu: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        }
    }
})

# İlk yüklemede kullanıcıları listele
Load-Users

# Grup Yönetimi sekmesi
$tabGroups = New-Object System.Windows.Forms.TabPage
$tabGroups.Text = "🏷️ Grup Yönetimi"
$tabGroups.BackColor = $backgroundColor
$tabControl.TabPages.Add($tabGroups)

# Sol panel - Grup listesi
$groupsLeftPanel = New-Object System.Windows.Forms.Panel
$groupsLeftPanel.Location = New-Object System.Drawing.Point(20, 20)
$groupsLeftPanel.Size = New-Object System.Drawing.Size(400, 580)
$groupsLeftPanel.BackColor = $cardColor
$groupsLeftPanel.BorderStyle = "FixedSingle"
$tabGroups.Controls.Add($groupsLeftPanel)

$groupsTitle = New-Object System.Windows.Forms.Label
$groupsTitle.Location = New-Object System.Drawing.Point(20, 15)
$groupsTitle.Size = New-Object System.Drawing.Size(200, 30)
$groupsTitle.Text = "🏷️ Yerel Gruplar"
$groupsTitle.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
$groupsTitle.ForeColor = $textColor
$groupsLeftPanel.Controls.Add($groupsTitle)

# Grup listesi
$listBoxGroups = New-Object System.Windows.Forms.ListBox
$listBoxGroups.Location = New-Object System.Drawing.Point(20, 60)
$listBoxGroups.Size = New-Object System.Drawing.Size(360, 400)
$listBoxGroups.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$listBoxGroups.BackColor = [System.Drawing.Color]::White
$groupsLeftPanel.Controls.Add($listBoxGroups)

# Grup yenileme butonu
$btnRefreshGroups = New-Object System.Windows.Forms.Button
$btnRefreshGroups.Location = New-Object System.Drawing.Point(300, 15)
$btnRefreshGroups.Size = New-Object System.Drawing.Size(80, 30)
$btnRefreshGroups.Text = "🔄 Yenile"
$btnRefreshGroups.BackColor = $secondaryColor
$btnRefreshGroups.ForeColor = [System.Drawing.Color]::White
$btnRefreshGroups.FlatStyle = "Flat"
$btnRefreshGroups.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$groupsLeftPanel.Controls.Add($btnRefreshGroups)

# Grup işlem butonları
$groupActionPanel = New-Object System.Windows.Forms.Panel
$groupActionPanel.Location = New-Object System.Drawing.Point(20, 480)
$groupActionPanel.Size = New-Object System.Drawing.Size(360, 80)
$groupActionPanel.BackColor = $cardColor
$groupsLeftPanel.Controls.Add($groupActionPanel)

$btnCreateGroup = New-Object System.Windows.Forms.Button
$btnCreateGroup.Location = New-Object System.Drawing.Point(10, 10)
$btnCreateGroup.Size = New-Object System.Drawing.Size(100, 30)
$btnCreateGroup.Text = "➕ Grup Oluştur"
$btnCreateGroup.BackColor = $successColor
$btnCreateGroup.ForeColor = [System.Drawing.Color]::White
$btnCreateGroup.FlatStyle = "Flat"
$btnCreateGroup.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$groupActionPanel.Controls.Add($btnCreateGroup)

$btnDeleteGroup = New-Object System.Windows.Forms.Button
$btnDeleteGroup.Location = New-Object System.Drawing.Point(120, 10)
$btnDeleteGroup.Size = New-Object System.Drawing.Size(100, 30)
$btnDeleteGroup.Text = "🗑️ Grup Sil"
$btnDeleteGroup.BackColor = [System.Drawing.Color]::FromArgb(231, 76, 60)
$btnDeleteGroup.ForeColor = [System.Drawing.Color]::White
$btnDeleteGroup.FlatStyle = "Flat"
$btnDeleteGroup.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$btnDeleteGroup.Enabled = $false
$groupActionPanel.Controls.Add($btnDeleteGroup)

# Sağ panel - Grup üyeleri
$groupsRightPanel = New-Object System.Windows.Forms.Panel
$groupsRightPanel.Location = New-Object System.Drawing.Point(440, 20)
$groupsRightPanel.Size = New-Object System.Drawing.Size(380, 580)
$groupsRightPanel.BackColor = $cardColor
$groupsRightPanel.BorderStyle = "FixedSingle"
$tabGroups.Controls.Add($groupsRightPanel)

$groupMembersTitle = New-Object System.Windows.Forms.Label
$groupMembersTitle.Location = New-Object System.Drawing.Point(20, 15)
$groupMembersTitle.Size = New-Object System.Drawing.Size(300, 30)
$groupMembersTitle.Text = "👥 Grup Üyeleri"
$groupMembersTitle.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
$groupMembersTitle.ForeColor = $textColor
$groupsRightPanel.Controls.Add($groupMembersTitle)

# Grup üyeleri listesi
$listBoxGroupMembers = New-Object System.Windows.Forms.ListBox
$listBoxGroupMembers.Location = New-Object System.Drawing.Point(20, 60)
$listBoxGroupMembers.Size = New-Object System.Drawing.Size(340, 300)
$listBoxGroupMembers.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$listBoxGroupMembers.BackColor = [System.Drawing.Color]::White
$groupsRightPanel.Controls.Add($listBoxGroupMembers)

# Kullanıcı ekleme bölümü
$addUserLabel = New-Object System.Windows.Forms.Label
$addUserLabel.Location = New-Object System.Drawing.Point(20, 380)
$addUserLabel.Size = New-Object System.Drawing.Size(150, 25)
$addUserLabel.Text = "Kullanıcı Ekle:"
$addUserLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$addUserLabel.ForeColor = $textColor
$groupsRightPanel.Controls.Add($addUserLabel)

$comboAddUser = New-Object System.Windows.Forms.ComboBox
$comboAddUser.Location = New-Object System.Drawing.Point(20, 410)
$comboAddUser.Size = New-Object System.Drawing.Size(200, 25)
$comboAddUser.DropDownStyle = "DropDownList"
$comboAddUser.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$groupsRightPanel.Controls.Add($comboAddUser)

$btnAddUserToGroup = New-Object System.Windows.Forms.Button
$btnAddUserToGroup.Location = New-Object System.Drawing.Point(230, 408)
$btnAddUserToGroup.Size = New-Object System.Drawing.Size(60, 30)
$btnAddUserToGroup.Text = "Ekle"
$btnAddUserToGroup.BackColor = $successColor
$btnAddUserToGroup.ForeColor = [System.Drawing.Color]::White
$btnAddUserToGroup.FlatStyle = "Flat"
$btnAddUserToGroup.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$btnAddUserToGroup.Enabled = $false
$groupsRightPanel.Controls.Add($btnAddUserToGroup)

$btnRemoveUserFromGroup = New-Object System.Windows.Forms.Button
$btnRemoveUserFromGroup.Location = New-Object System.Drawing.Point(300, 408)
$btnRemoveUserFromGroup.Size = New-Object System.Drawing.Size(60, 30)
$btnRemoveUserFromGroup.Text = "Çıkar"
$btnRemoveUserFromGroup.BackColor = [System.Drawing.Color]::FromArgb(231, 76, 60)
$btnRemoveUserFromGroup.ForeColor = [System.Drawing.Color]::White
$btnRemoveUserFromGroup.FlatStyle = "Flat"
$btnRemoveUserFromGroup.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$btnRemoveUserFromGroup.Enabled = $false
$groupsRightPanel.Controls.Add($btnRemoveUserFromGroup)

# Grup bilgileri bölümü
$groupInfoLabel = New-Object System.Windows.Forms.Label
$groupInfoLabel.Location = New-Object System.Drawing.Point(20, 460)
$groupInfoLabel.Size = New-Object System.Drawing.Size(150, 25)
$groupInfoLabel.Text = "Grup Açıklaması:"
$groupInfoLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$groupInfoLabel.ForeColor = $textColor
$groupsRightPanel.Controls.Add($groupInfoLabel)

$textGroupDescription = New-Object System.Windows.Forms.TextBox
$textGroupDescription.Location = New-Object System.Drawing.Point(20, 490)
$textGroupDescription.Size = New-Object System.Drawing.Size(340, 60)
$textGroupDescription.Multiline = $true
$textGroupDescription.ReadOnly = $true
$textGroupDescription.BackColor = [System.Drawing.Color]::FromArgb(250, 250, 250)
$textGroupDescription.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$groupsRightPanel.Controls.Add($textGroupDescription)

# Grupları yükleme fonksiyonu
function Load-Groups {
    try {
        $listBoxGroups.Items.Clear()
        $groups = Get-LocalGroup | Sort-Object Name
        
        foreach ($group in $groups) {
            $listBoxGroups.Items.Add($group.Name) | Out-Null
        }
        
        $groupsTitle.Text = "🏷️ Yerel Gruplar ($($groups.Count) grup)"
        
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Grup listesi yüklenirken hata oluştu: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
    }
}

# Grup üyelerini yükleme fonksiyonu
function Load-GroupMembers($groupName) {
    try {
        $listBoxGroupMembers.Items.Clear()
        $textGroupDescription.Text = ""
        
        if ([string]::IsNullOrEmpty($groupName)) { return }
        
        $group = Get-LocalGroup -Name $groupName
        $textGroupDescription.Text = $group.Description
        $groupMembersTitle.Text = "👥 $groupName Grup Üyeleri"
        
        $members = Get-LocalGroupMember -Group $groupName | Sort-Object Name
        foreach ($member in $members) {
            $memberName = $member.Name
            if ($memberName.Contains('\')) {
                $memberName = $memberName.Split('\')[-1]
            }
            $listBoxGroupMembers.Items.Add($memberName) | Out-Null
        }
        
    } catch {
        $groupMembersTitle.Text = "👥 Grup Üyeleri"
        if ($_.Exception.Message -notlike "*üye bulunamadı*") {
            [System.Windows.Forms.MessageBox]::Show("Grup üyeleri yüklenirken hata oluştu: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        }
    }
}

# Kullanıcı listesini combo box'a yükleme
function Load-UsersToCombo {
    try {
        $comboAddUser.Items.Clear()
        $users = Get-LocalUser | Where-Object { $_.Enabled -eq $true -and $_.Name -notlike "Guest" -and $_.Name -notlike "DefaultAccount" -and $_.Name -notlike "WDAGUtilityAccount" } | Sort-Object Name
        
        foreach ($user in $users) {
            $comboAddUser.Items.Add($user.Name) | Out-Null
        }
        
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Kullanıcı listesi yüklenirken hata oluştu: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
    }
}

# Grup seçim olayı
$listBoxGroups.Add_SelectedIndexChanged({
    $selectedGroup = $listBoxGroups.SelectedItem
    $btnDeleteGroup.Enabled = $selectedGroup -ne $null -and $selectedGroup -notin @("Administrators", "Users", "Guests", "Remote Desktop Users", "Power Users", "Backup Operators")
    $btnAddUserToGroup.Enabled = $selectedGroup -ne $null
    $btnRemoveUserFromGroup.Enabled = $false
    Load-GroupMembers -groupName $selectedGroup
})

# Grup üyesi seçim olayı
$listBoxGroupMembers.Add_SelectedIndexChanged({
    $btnRemoveUserFromGroup.Enabled = $listBoxGroupMembers.SelectedItem -ne $null -and $listBoxGroups.SelectedItem -ne $null
})

# Grup yenileme
$btnRefreshGroups.Add_Click({
    Load-Groups
    Load-UsersToCombo
})

# Grup oluşturma
$btnCreateGroup.Add_Click({
    $createGroupForm = New-Object System.Windows.Forms.Form
    $createGroupForm.Text = "Yeni Grup Oluştur"
    $createGroupForm.Size = New-Object System.Drawing.Size(400, 300)
    $createGroupForm.StartPosition = "CenterParent"
    $createGroupForm.FormBorderStyle = "FixedDialog"
    $createGroupForm.MaximizeBox = $false
    $createGroupForm.MinimizeBox = $false
    $createGroupForm.BackColor = $backgroundColor
    
    $lblGroupName = New-Object System.Windows.Forms.Label
    $lblGroupName.Location = New-Object System.Drawing.Point(20, 30)
    $lblGroupName.Size = New-Object System.Drawing.Size(100, 23)
    $lblGroupName.Text = "Grup Adı:"
    $createGroupForm.Controls.Add($lblGroupName)
    
    $txtGroupName = New-Object System.Windows.Forms.TextBox
    $txtGroupName.Location = New-Object System.Drawing.Point(130, 28)
    $txtGroupName.Size = New-Object System.Drawing.Size(220, 23)
    $createGroupForm.Controls.Add($txtGroupName)
    
    $lblGroupDesc = New-Object System.Windows.Forms.Label
    $lblGroupDesc.Location = New-Object System.Drawing.Point(20, 70)
    $lblGroupDesc.Size = New-Object System.Drawing.Size(100, 23)
    $lblGroupDesc.Text = "Açıklama:"
    $createGroupForm.Controls.Add($lblGroupDesc)
    
    $txtGroupDesc = New-Object System.Windows.Forms.TextBox
    $txtGroupDesc.Location = New-Object System.Drawing.Point(130, 68)
    $txtGroupDesc.Size = New-Object System.Drawing.Size(220, 80)
    $txtGroupDesc.Multiline = $true
    $createGroupForm.Controls.Add($txtGroupDesc)
    
    $btnOkGroup = New-Object System.Windows.Forms.Button
    $btnOkGroup.Location = New-Object System.Drawing.Point(200, 200)
    $btnOkGroup.Size = New-Object System.Drawing.Size(70, 30)
    $btnOkGroup.Text = "Oluştur"
    $btnOkGroup.BackColor = $successColor
    $btnOkGroup.ForeColor = [System.Drawing.Color]::White
    $btnOkGroup.FlatStyle = "Flat"
    $btnOkGroup.DialogResult = [System.Windows.Forms.DialogResult]::OK
    $createGroupForm.Controls.Add($btnOkGroup)
    
    $btnCancelGroup = New-Object System.Windows.Forms.Button
    $btnCancelGroup.Location = New-Object System.Drawing.Point(280, 200)
    $btnCancelGroup.Size = New-Object System.Drawing.Size(70, 30)
    $btnCancelGroup.Text = "İptal"
    $btnCancelGroup.BackColor = [System.Drawing.Color]::FromArgb(231, 76, 60)
    $btnCancelGroup.ForeColor = [System.Drawing.Color]::White
    $btnCancelGroup.FlatStyle = "Flat"
    $btnCancelGroup.DialogResult = [System.Windows.Forms.DialogResult]::Cancel
    $createGroupForm.Controls.Add($btnCancelGroup)
    
    if ($createGroupForm.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        if (![string]::IsNullOrWhiteSpace($txtGroupName.Text)) {
            try {
                $groupParams = @{ Name = $txtGroupName.Text.Trim() }
                if (![string]::IsNullOrWhiteSpace($txtGroupDesc.Text)) {
                    $groupParams.Description = $txtGroupDesc.Text.Trim()
                }
                
                New-LocalGroup @groupParams
                [System.Windows.Forms.MessageBox]::Show("Grup '$($txtGroupName.Text)' başarıyla oluşturuldu.", "Başarılı", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
                Load-Groups
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Grup oluşturulurken hata oluştu: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
            }
        } else {
            [System.Windows.Forms.MessageBox]::Show("Grup adı boş olamaz!", "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning)
        }
    }
})

# Grup silme
$btnDeleteGroup.Add_Click({
    if ($listBoxGroups.SelectedItem -eq $null) { return }
    
    $selectedGroup = $listBoxGroups.SelectedItem
    $result = [System.Windows.Forms.MessageBox]::Show("'$selectedGroup' grubunu silmek istediğinizden emin misiniz?", "Grup Sil", [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
    
    if ($result -eq [System.Windows.Forms.DialogResult]::Yes) {
        try {
            Remove-LocalGroup -Name $selectedGroup
            [System.Windows.Forms.MessageBox]::Show("Grup '$selectedGroup' başarıyla silindi.", "Başarılı", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
            Load-Groups
            $listBoxGroupMembers.Items.Clear()
            $textGroupDescription.Text = ""
            $groupMembersTitle.Text = "👥 Grup Üyeleri"
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Grup silinirken hata oluştu: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        }
    }
})

# Kullanıcıyı gruba ekleme
$btnAddUserToGroup.Add_Click({
    if ($listBoxGroups.SelectedItem -eq $null -or $comboAddUser.SelectedItem -eq $null) { return }
    
    $selectedGroup = $listBoxGroups.SelectedItem
    $selectedUser = $comboAddUser.SelectedItem
    
    try {
        Add-LocalGroupMember -Group $selectedGroup -Member $selectedUser
        [System.Windows.Forms.MessageBox]::Show("Kullanıcı '$selectedUser' grup '$selectedGroup' grubuna eklendi.", "Başarılı", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
        Load-GroupMembers -groupName $selectedGroup
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Kullanıcı gruba eklenirken hata oluştu: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
    }
})

# Kullanıcıyı gruptan çıkarma
$btnRemoveUserFromGroup.Add_Click({
    if ($listBoxGroups.SelectedItem -eq $null -or $listBoxGroupMembers.SelectedItem -eq $null) { return }
    
    $selectedGroup = $listBoxGroups.SelectedItem
    $selectedUser = $listBoxGroupMembers.SelectedItem
    
    $result = [System.Windows.Forms.MessageBox]::Show("'$selectedUser' kullanıcısını '$selectedGroup' grubundan çıkarmak istediğinizden emin misiniz?", "Kullanıcıyı Gruptan Çıkar", [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
    
    if ($result -eq [System.Windows.Forms.DialogResult]::Yes) {
        try {
            Remove-LocalGroupMember -Group $selectedGroup -Member $selectedUser -Confirm:$false
            [System.Windows.Forms.MessageBox]::Show("Kullanıcı '$selectedUser' grup '$selectedGroup' grubundan çıkarıldı.", "Başarılı", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
            Load-GroupMembers -groupName $selectedGroup
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Kullanıcı gruptan çıkarılırken hata oluştu: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        }
    }
})

# İlk yüklemede grupları ve kullanıcıları listele
Load-Groups
Load-UsersToCombo

# Toplu İşlemler sekmesi
$tabBulkOps = New-Object System.Windows.Forms.TabPage
$tabBulkOps.Text = "📊 Toplu İşlemler"
$tabBulkOps.BackColor = $backgroundColor
$tabControl.TabPages.Add($tabBulkOps)

# Ana panel
$bulkPanel = New-Object System.Windows.Forms.Panel
$bulkPanel.Location = New-Object System.Drawing.Point(20, 20)
$bulkPanel.Size = New-Object System.Drawing.Size(800, 580)
$bulkPanel.BackColor = $cardColor
$bulkPanel.BorderStyle = "FixedSingle"
$tabBulkOps.Controls.Add($bulkPanel)

$bulkTitle = New-Object System.Windows.Forms.Label
$bulkTitle.Location = New-Object System.Drawing.Point(20, 15)
$bulkTitle.Size = New-Object System.Drawing.Size(300, 30)
$bulkTitle.Text = "📊 Toplu Kullanıcı İşlemleri"
$bulkTitle.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
$bulkTitle.ForeColor = $textColor
$bulkPanel.Controls.Add($bulkTitle)

# Dışa aktarma bölümü
$exportSection = New-Object System.Windows.Forms.GroupBox
$exportSection.Location = New-Object System.Drawing.Point(30, 60)
$exportSection.Size = New-Object System.Drawing.Size(360, 200)
$exportSection.Text = "📤 Kullanıcıları Dışa Aktar"
$exportSection.Font = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
$exportSection.ForeColor = $textColor
$bulkPanel.Controls.Add($exportSection)

$exportInfo = New-Object System.Windows.Forms.Label
$exportInfo.Location = New-Object System.Drawing.Point(15, 30)
$exportInfo.Size = New-Object System.Drawing.Size(330, 40)
$exportInfo.Text = "Mevcut kullanıcı verilerini CSV formatında dışa aktarın. Kullanıcı adı, tam ad, açıklama ve grup üyelikleri dahil edilir."
$exportInfo.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$exportInfo.ForeColor = $textColor
$exportSection.Controls.Add($exportInfo)

$chkIncludePasswords = New-Object System.Windows.Forms.CheckBox
$chkIncludePasswords.Location = New-Object System.Drawing.Point(15, 80)
$chkIncludePasswords.Size = New-Object System.Drawing.Size(300, 25)
$chkIncludePasswords.Text = "Şifre durumlarını dahil et (güvenli)"
$chkIncludePasswords.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$chkIncludePasswords.Checked = $true
$exportSection.Controls.Add($chkIncludePasswords)

$chkIncludeSystemInfo = New-Object System.Windows.Forms.CheckBox
$chkIncludeSystemInfo.Location = New-Object System.Drawing.Point(15, 105)
$chkIncludeSystemInfo.Size = New-Object System.Drawing.Size(300, 25)
$chkIncludeSystemInfo.Text = "Son giriş ve hesap durumu bilgilerini dahil et"
$chkIncludeSystemInfo.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$chkIncludeSystemInfo.Checked = $true
$exportSection.Controls.Add($chkIncludeSystemInfo)

$btnExportUsers = New-Object System.Windows.Forms.Button
$btnExportUsers.Location = New-Object System.Drawing.Point(15, 145)
$btnExportUsers.Size = New-Object System.Drawing.Size(150, 35)
$btnExportUsers.Text = "📤 CSV'ye Aktar"
$btnExportUsers.BackColor = $primaryColor
$btnExportUsers.ForeColor = [System.Drawing.Color]::White
$btnExportUsers.FlatStyle = "Flat"
$btnExportUsers.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$exportSection.Controls.Add($btnExportUsers)

# İçe aktarma bölümü
$importSection = New-Object System.Windows.Forms.GroupBox
$importSection.Location = New-Object System.Drawing.Point(410, 60)
$importSection.Size = New-Object System.Drawing.Size(360, 200)
$importSection.Text = "📥 Kullanıcıları İçe Aktar"
$importSection.Font = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
$importSection.ForeColor = $textColor
$bulkPanel.Controls.Add($importSection)

$importInfo = New-Object System.Windows.Forms.Label
$importInfo.Location = New-Object System.Drawing.Point(15, 30)
$importInfo.Size = New-Object System.Drawing.Size(330, 60)
$importInfo.Text = "CSV dosyasından toplu kullanıcı oluşturun. Format: Username,FullName,Description,Password,IsAdmin,IsRDP. Şifreler rastgele oluşturulacaksa Password sütununu boş bırakın."
$importInfo.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$importInfo.ForeColor = $textColor
$importSection.Controls.Add($importInfo)

$lblSelectedFile = New-Object System.Windows.Forms.Label
$lblSelectedFile.Location = New-Object System.Drawing.Point(15, 95)
$lblSelectedFile.Size = New-Object System.Drawing.Size(330, 20)
$lblSelectedFile.Text = "Dosya seçilmedi"
$lblSelectedFile.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$lblSelectedFile.ForeColor = [System.Drawing.Color]::Gray
$importSection.Controls.Add($lblSelectedFile)

$btnSelectFile = New-Object System.Windows.Forms.Button
$btnSelectFile.Location = New-Object System.Drawing.Point(15, 120)
$btnSelectFile.Size = New-Object System.Drawing.Size(120, 30)
$btnSelectFile.Text = "📁 Dosya Seç"
$btnSelectFile.BackColor = $secondaryColor
$btnSelectFile.ForeColor = [System.Drawing.Color]::White
$btnSelectFile.FlatStyle = "Flat"
$btnSelectFile.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$importSection.Controls.Add($btnSelectFile)

$btnImportUsers = New-Object System.Windows.Forms.Button
$btnImportUsers.Location = New-Object System.Drawing.Point(145, 120)
$btnImportUsers.Size = New-Object System.Drawing.Size(120, 30)
$btnImportUsers.Text = "📥 İçe Aktar"
$btnImportUsers.BackColor = $successColor
$btnImportUsers.ForeColor = [System.Drawing.Color]::White
$btnImportUsers.FlatStyle = "Flat"
$btnImportUsers.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$btnImportUsers.Enabled = $false
$importSection.Controls.Add($btnImportUsers)

$btnDownloadTemplate = New-Object System.Windows.Forms.Button
$btnDownloadTemplate.Location = New-Object System.Drawing.Point(275, 120)
$btnDownloadTemplate.Size = New-Object System.Drawing.Size(70, 30)
$btnDownloadTemplate.Text = "📋 Şablon"
$btnDownloadTemplate.BackColor = $warningColor
$btnDownloadTemplate.ForeColor = [System.Drawing.Color]::White
$btnDownloadTemplate.FlatStyle = "Flat"
$btnDownloadTemplate.Font = New-Object System.Drawing.Font("Segoe UI", 8, [System.Drawing.FontStyle]::Bold)
$importSection.Controls.Add($btnDownloadTemplate)

# İşlem geçmişi bölümü
$logSection = New-Object System.Windows.Forms.GroupBox
$logSection.Location = New-Object System.Drawing.Point(30, 280)
$logSection.Size = New-Object System.Drawing.Size(740, 280)
$logSection.Text = "📋 İşlem Geçmişi"
$logSection.Font = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
$logSection.ForeColor = $textColor
$bulkPanel.Controls.Add($logSection)

$textBulkLog = New-Object System.Windows.Forms.TextBox
$textBulkLog.Location = New-Object System.Drawing.Point(15, 25)
$textBulkLog.Size = New-Object System.Drawing.Size(710, 240)
$textBulkLog.Multiline = $true
$textBulkLog.ReadOnly = $true
$textBulkLog.ScrollBars = "Vertical"
$textBulkLog.BackColor = [System.Drawing.Color]::White
$textBulkLog.Font = New-Object System.Drawing.Font("Courier New", 9)
$textBulkLog.Text = "Toplu işlem geçmişi burada görüntülenecek...`n"
$logSection.Controls.Add($textBulkLog)

# Global değişken
$script:selectedImportFile = $null

# Dosya seçme dialog'u
$btnSelectFile.Add_Click({
    $openFileDialog = New-Object System.Windows.Forms.OpenFileDialog
    $openFileDialog.Title = "CSV Dosyası Seçin"
    $openFileDialog.Filter = "CSV Dosyaları (*.csv)|*.csv|Tüm Dosyalar (*.*)|*.*"
    $openFileDialog.FilterIndex = 1
    
    if ($openFileDialog.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        $script:selectedImportFile = $openFileDialog.FileName
        $lblSelectedFile.Text = "Seçilen dosya: " + (Split-Path $script:selectedImportFile -Leaf)
        $lblSelectedFile.ForeColor = $successColor
        $btnImportUsers.Enabled = $true
    }
})

# Şablon indirme
$btnDownloadTemplate.Add_Click({
    $saveFileDialog = New-Object System.Windows.Forms.SaveFileDialog
    $saveFileDialog.Title = "CSV Şablonunu Kaydet"
    $saveFileDialog.Filter = "CSV Dosyaları (*.csv)|*.csv"
    $saveFileDialog.FileName = "kullanici_sablonu.csv"
    
    if ($saveFileDialog.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        try {
            $templateContent = @"
Username,FullName,Description,Password,IsAdmin,IsRDP
ornek_kullanici1,Örnek Kullanıcı 1,Test kullanıcısı,MyPassword123!,true,false
ornek_kullanici2,Örnek Kullanıcı 2,Başka bir test kullanıcısı,,false,true
"@
            [System.IO.File]::WriteAllText($saveFileDialog.FileName, $templateContent, [System.Text.Encoding]::UTF8)
            $textBulkLog.AppendText("$(Get-Date -Format 'HH:mm:ss') - CSV şablonu oluşturuldu: $($saveFileDialog.FileName)`n")
            [System.Windows.Forms.MessageBox]::Show("CSV şablonu başarıyla oluşturuldu: $($saveFileDialog.FileName)", "Başarılı", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Şablon oluşturulurken hata oluştu: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        }
    }
})

# Kullanıcıları dışa aktar
$btnExportUsers.Add_Click({
    $saveFileDialog = New-Object System.Windows.Forms.SaveFileDialog
    $saveFileDialog.Title = "Kullanıcı Listesini CSV Olarak Kaydet"
    $saveFileDialog.Filter = "CSV Dosyaları (*.csv)|*.csv"
    $saveFileDialog.FileName = "kullanicilar_" + (Get-Date -Format "yyyyMMdd_HHmm") + ".csv"
    
    if ($saveFileDialog.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        try {
            $textBulkLog.AppendText("$(Get-Date -Format 'HH:mm:ss') - Kullanıcı dışa aktarma başlatıldı...`n")
            
            # Başlık satırı
            $csvContent = "Username,FullName,Description"
            
            if ($chkIncludePasswords.Checked) {
                $csvContent += ",PasswordNeverExpires"
            }
            
            if ($chkIncludeSystemInfo.Checked) {
                $csvContent += ",Enabled,LastLogon"
            }
            
            $csvContent += ",IsAdmin,IsRemoteDesktop`n"
            
            # Kullanıcı verilerini al
            $users = Get-LocalUser | Where-Object { $_.Name -notlike "Guest" -and $_.Name -notlike "DefaultAccount" -and $_.Name -notlike "WDAGUtilityAccount" }
            
            $exportedCount = 0
            foreach ($user in $users) {
                $line = "`"$($user.Name)`",`"$($user.FullName)`",`"$($user.Description)`""
                
                if ($chkIncludePasswords.Checked) {
                    $line += ",`"$($user.PasswordNeverExpires)`""
                }
                
                if ($chkIncludeSystemInfo.Checked) {
                    $lastLogon = if ($user.LastLogon) { $user.LastLogon.ToString("yyyy-MM-dd HH:mm:ss") } else { "Never" }
                    $line += ",`"$($user.Enabled)`",`"$lastLogon`""
                }
                
                # Grup üyeliklerini kontrol et
                $isAdmin = $false
                $isRDP = $false
                try {
                    $adminMembers = Get-LocalGroupMember -Group "Administrators" -ErrorAction SilentlyContinue | Where-Object { $_.Name -like "*$($user.Name)" }
                    $isAdmin = $adminMembers -ne $null
                } catch { }
                
                try {
                    $rdpMembers = Get-LocalGroupMember -Group "Remote Desktop Users" -ErrorAction SilentlyContinue | Where-Object { $_.Name -like "*$($user.Name)" }
                    $isRDP = $rdpMembers -ne $null
                } catch { }
                
                $line += ",`"$isAdmin`",`"$isRDP`"`n"
                $csvContent += $line
                $exportedCount++
            }
            
            [System.IO.File]::WriteAllText($saveFileDialog.FileName, $csvContent, [System.Text.Encoding]::UTF8)
            $textBulkLog.AppendText("$(Get-Date -Format 'HH:mm:ss') - $exportedCount kullanıcı başarıyla dışa aktarıldı: $($saveFileDialog.FileName)`n")
            [System.Windows.Forms.MessageBox]::Show("$exportedCount kullanıcı başarıyla dışa aktarıldı: $($saveFileDialog.FileName)", "Başarılı", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
        } catch {
            $errorMsg = "Dışa aktarma sırasında hata oluştu: " + $_.Exception.Message
            $textBulkLog.AppendText("$(Get-Date -Format 'HH:mm:ss') - HATA: $errorMsg`n")
            [System.Windows.Forms.MessageBox]::Show($errorMsg, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        }
    }
})

# Kullanıcıları içe aktar
$btnImportUsers.Add_Click({
    if ([string]::IsNullOrEmpty($script:selectedImportFile) -or !(Test-Path $script:selectedImportFile)) {
        [System.Windows.Forms.MessageBox]::Show("Lütfen geçerli bir CSV dosyası seçin.", "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning)
        return
    }
    
    $result = [System.Windows.Forms.MessageBox]::Show("CSV dosyasındaki kullanıcıları oluşturmak istediğinizden emin misiniz? Bu işlem geri alınamaz.", "Onay", [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
    
    if ($result -eq [System.Windows.Forms.DialogResult]::Yes) {
        try {
            $textBulkLog.AppendText("$(Get-Date -Format 'HH:mm:ss') - Kullanıcı içe aktarma başlatıldı: $script:selectedImportFile`n")
            
            $csvContent = Get-Content $script:selectedImportFile -Encoding UTF8
            $headers = $csvContent[0].Split(',')
            
            $createdCount = 0
            $errorCount = 0
            
            for ($i = 1; $i -lt $csvContent.Length; $i++) {
                $line = $csvContent[$i]
                if ([string]::IsNullOrWhiteSpace($line)) { continue }
                
                try {
                    $values = $line.Split(',')
                    for ($j = 0; $j -lt $values.Length; $j++) {
                        $values[$j] = $values[$j].Trim('"')
                    }
                    
                    $username = $values[0].Trim()
                    $fullName = if ($values.Length -gt 1) { $values[1].Trim() } else { "" }
                    $description = if ($values.Length -gt 2) { $values[2].Trim() } else { "" }
                    $password = if ($values.Length -gt 3 -and ![string]::IsNullOrWhiteSpace($values[3])) { $values[3].Trim() } else { Generate-RandomPassword -Length 12 }
                    $isAdmin = if ($values.Length -gt 4) { $values[4].Trim() -eq "true" } else { $false }
                    $isRDP = if ($values.Length -gt 5) { $values[5].Trim() -eq "true" } else { $false }
                    
                    if ([string]::IsNullOrWhiteSpace($username)) {
                        $textBulkLog.AppendText("$(Get-Date -Format 'HH:mm:ss') - UYARI: Satır $($i+1) atlandı - Kullanıcı adı boş`n")
                        continue
                    }
                    
                    # Kullanıcı oluştur
                    $securePassword = ConvertTo-SecureString $password -AsPlainText -Force
                    $userParams = @{
                        Name = $username
                        Password = $securePassword
                        AccountNeverExpires = $true
                        PasswordNeverExpires = $true
                    }
                    
                    if (![string]::IsNullOrWhiteSpace($fullName)) {
                        $userParams.FullName = $fullName
                    }
                    
                    if (![string]::IsNullOrWhiteSpace($description)) {
                        $userParams.Description = $description
                    }
                    
                    New-LocalUser @userParams
                    
                    # Kullanıcıyı etkinleştir
                    try {
                        Enable-LocalUser -Name $username -ErrorAction SilentlyContinue
                    } catch { }
                    
                    # Grup üyelikleri
                    if ($isAdmin) {
                        try { Add-LocalGroupMember -Group "Administrators" -Member $username -ErrorAction SilentlyContinue } catch { }
                    }
                    
                    if ($isRDP) {
                        try { Add-LocalGroupMember -Group "Remote Desktop Users" -Member $username -ErrorAction SilentlyContinue } catch { }
                    }
                    
                    $textBulkLog.AppendText("$(Get-Date -Format 'HH:mm:ss') - ✓ Kullanıcı oluşturuldu: $username (Şifre: $password)`n")
                    $createdCount++
                    
                } catch {
                    $errorCount++
                    $textBulkLog.AppendText("$(Get-Date -Format 'HH:mm:ss') - ✗ Hata (Satır $($i+1)): $($_.Exception.Message)`n")
                }
            }
            
            $textBulkLog.AppendText("$(Get-Date -Format 'HH:mm:ss') - İçe aktarma tamamlandı. Oluşturulan: $createdCount, Hata: $errorCount`n")
            [System.Windows.Forms.MessageBox]::Show("İçe aktarma tamamlandı.`nOluşturulan kullanıcı: $createdCount`nHata sayısı: $errorCount`n`nDetaylar için işlem geçmişini kontrol edin.", "Tamamlandı", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
            
            # Kullanıcı listesini yenile
            Load-Users
            
        } catch {
            $errorMsg = "İçe aktarma sırasında genel hata oluştu: " + $_.Exception.Message
            $textBulkLog.AppendText("$(Get-Date -Format 'HH:mm:ss') - GENEL HATA: $errorMsg`n")
            [System.Windows.Forms.MessageBox]::Show($errorMsg, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        }
    }
})

# Sistem Bilgileri sekmesi
$tabSystem = New-Object System.Windows.Forms.TabPage
$tabSystem.Text = "🖥️ Sistem Bilgileri"
$tabSystem.BackColor = $backgroundColor
$tabControl.TabPages.Add($tabSystem)

# Sistem bilgileri paneli
$systemPanel = New-Object System.Windows.Forms.Panel
$systemPanel.Location = New-Object System.Drawing.Point(20, 20)
$systemPanel.Size = New-Object System.Drawing.Size(800, 580)
$systemPanel.BackColor = $cardColor
$systemPanel.BorderStyle = "FixedSingle"
$tabSystem.Controls.Add($systemPanel)

$systemTitle = New-Object System.Windows.Forms.Label
$systemTitle.Location = New-Object System.Drawing.Point(20, 15)
$systemTitle.Size = New-Object System.Drawing.Size(300, 30)
$systemTitle.Text = "🖥️ Sistem Durumu ve Günlükler"
$systemTitle.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
$systemTitle.ForeColor = $textColor
$systemPanel.Controls.Add($systemTitle)

# Sol panel - Sistem bilgileri
$systemInfoPanel = New-Object System.Windows.Forms.Panel
$systemInfoPanel.Location = New-Object System.Drawing.Point(20, 60)
$systemInfoPanel.Size = New-Object System.Drawing.Size(370, 300)
$systemInfoPanel.BackColor = [System.Drawing.Color]::FromArgb(250, 250, 250)
$systemInfoPanel.BorderStyle = "FixedSingle"
$systemPanel.Controls.Add($systemInfoPanel)

$systemInfoTitle = New-Object System.Windows.Forms.Label
$systemInfoTitle.Location = New-Object System.Drawing.Point(10, 10)
$systemInfoTitle.Size = New-Object System.Drawing.Size(200, 25)
$systemInfoTitle.Text = "📊 Sistem Özeti"
$systemInfoTitle.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$systemInfoTitle.ForeColor = $textColor
$systemInfoPanel.Controls.Add($systemInfoTitle)

$systemInfoText = New-Object System.Windows.Forms.TextBox
$systemInfoText.Location = New-Object System.Drawing.Point(10, 40)
$systemInfoText.Size = New-Object System.Drawing.Size(350, 250)
$systemInfoText.Multiline = $true
$systemInfoText.ReadOnly = $true
$systemInfoText.ScrollBars = "Vertical"
$systemInfoText.BackColor = [System.Drawing.Color]::White
$systemInfoText.Font = New-Object System.Drawing.Font("Courier New", 9)
$systemInfoPanel.Controls.Add($systemInfoText)

# Sağ panel - Hızlı işlemler
$quickActionsPanel = New-Object System.Windows.Forms.Panel
$quickActionsPanel.Location = New-Object System.Drawing.Point(410, 60)
$quickActionsPanel.Size = New-Object System.Drawing.Size(370, 300)
$quickActionsPanel.BackColor = [System.Drawing.Color]::FromArgb(250, 250, 250)
$quickActionsPanel.BorderStyle = "FixedSingle"
$systemPanel.Controls.Add($quickActionsPanel)

$quickActionsTitle = New-Object System.Windows.Forms.Label
$quickActionsTitle.Location = New-Object System.Drawing.Point(10, 10)
$quickActionsTitle.Size = New-Object System.Drawing.Size(200, 25)
$quickActionsTitle.Text = "⚡ Hızlı İşlemler"
$quickActionsTitle.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$quickActionsTitle.ForeColor = $textColor
$quickActionsPanel.Controls.Add($quickActionsTitle)

# Hızlı işlem butonları
$btnOpenUserMgmt = New-Object System.Windows.Forms.Button
$btnOpenUserMgmt.Location = New-Object System.Drawing.Point(20, 50)
$btnOpenUserMgmt.Size = New-Object System.Drawing.Size(160, 35)
$btnOpenUserMgmt.Text = "👥 Kullanıcı Yönetimi"
$btnOpenUserMgmt.BackColor = $primaryColor
$btnOpenUserMgmt.ForeColor = [System.Drawing.Color]::White
$btnOpenUserMgmt.FlatStyle = "Flat"
$btnOpenUserMgmt.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$quickActionsPanel.Controls.Add($btnOpenUserMgmt)

$btnOpenGroupMgmt = New-Object System.Windows.Forms.Button
$btnOpenGroupMgmt.Location = New-Object System.Drawing.Point(190, 50)
$btnOpenGroupMgmt.Size = New-Object System.Drawing.Size(160, 35)
$btnOpenGroupMgmt.Text = "🏷️ Grup Yönetimi"
$btnOpenGroupMgmt.BackColor = $secondaryColor
$btnOpenGroupMgmt.ForeColor = [System.Drawing.Color]::White
$btnOpenGroupMgmt.FlatStyle = "Flat"
$btnOpenGroupMgmt.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$quickActionsPanel.Controls.Add($btnOpenGroupMgmt)

$btnOpenEventViewer = New-Object System.Windows.Forms.Button
$btnOpenEventViewer.Location = New-Object System.Drawing.Point(20, 95)
$btnOpenEventViewer.Size = New-Object System.Drawing.Size(160, 35)
$btnOpenEventViewer.Text = "📝 Olay Görüntüleyicisi"
$btnOpenEventViewer.BackColor = $warningColor
$btnOpenEventViewer.ForeColor = [System.Drawing.Color]::White
$btnOpenEventViewer.FlatStyle = "Flat"
$btnOpenEventViewer.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$quickActionsPanel.Controls.Add($btnOpenEventViewer)

$btnOpenServices = New-Object System.Windows.Forms.Button
$btnOpenServices.Location = New-Object System.Drawing.Point(190, 95)
$btnOpenServices.Size = New-Object System.Drawing.Size(160, 35)
$btnOpenServices.Text = "⚙️ Hizmetler"
$btnOpenServices.BackColor = $successColor
$btnOpenServices.ForeColor = [System.Drawing.Color]::White
$btnOpenServices.FlatStyle = "Flat"
$btnOpenServices.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$quickActionsPanel.Controls.Add($btnOpenServices)

$btnOpenNetworkAdapters = New-Object System.Windows.Forms.Button
$btnOpenNetworkAdapters.Location = New-Object System.Drawing.Point(20, 140)
$btnOpenNetworkAdapters.Size = New-Object System.Drawing.Size(160, 35)
$btnOpenNetworkAdapters.Text = "🌐 Ağ Bağlantıları"
$btnOpenNetworkAdapters.BackColor = [System.Drawing.Color]::FromArgb(155, 89, 182)
$btnOpenNetworkAdapters.ForeColor = [System.Drawing.Color]::White
$btnOpenNetworkAdapters.FlatStyle = "Flat"
$btnOpenNetworkAdapters.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$quickActionsPanel.Controls.Add($btnOpenNetworkAdapters)

$btnOpenRegistry = New-Object System.Windows.Forms.Button
$btnOpenRegistry.Location = New-Object System.Drawing.Point(190, 140)
$btnOpenRegistry.Size = New-Object System.Drawing.Size(160, 35)
$btnOpenRegistry.Text = "📋 Kayıt Defteri"
$btnOpenRegistry.BackColor = [System.Drawing.Color]::FromArgb(231, 76, 60)
$btnOpenRegistry.ForeColor = [System.Drawing.Color]::White
$btnOpenRegistry.FlatStyle = "Flat"
$btnOpenRegistry.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$quickActionsPanel.Controls.Add($btnOpenRegistry)

# Sistem bilgileri yenileme butonu
$btnRefreshSystemInfo = New-Object System.Windows.Forms.Button
$btnRefreshSystemInfo.Location = New-Object System.Drawing.Point(270, 10)
$btnRefreshSystemInfo.Size = New-Object System.Drawing.Size(80, 25)
$btnRefreshSystemInfo.Text = "🔄 Yenile"
$btnRefreshSystemInfo.BackColor = $secondaryColor
$btnRefreshSystemInfo.ForeColor = [System.Drawing.Color]::White
$btnRefreshSystemInfo.FlatStyle = "Flat"
$btnRefreshSystemInfo.Font = New-Object System.Drawing.Font("Segoe UI", 8, [System.Drawing.FontStyle]::Bold)
$systemInfoPanel.Controls.Add($btnRefreshSystemInfo)

# Alt panel - Güvenlik günlükleri
$securityLogPanel = New-Object System.Windows.Forms.Panel
$securityLogPanel.Location = New-Object System.Drawing.Point(20, 380)
$securityLogPanel.Size = New-Object System.Drawing.Size(760, 180)
$securityLogPanel.BackColor = [System.Drawing.Color]::FromArgb(250, 250, 250)
$securityLogPanel.BorderStyle = "FixedSingle"
$systemPanel.Controls.Add($securityLogPanel)

$securityLogTitle = New-Object System.Windows.Forms.Label
$securityLogTitle.Location = New-Object System.Drawing.Point(10, 10)
$securityLogTitle.Size = New-Object System.Drawing.Size(300, 25)
$securityLogTitle.Text = "🔒 Son Güvenlik Olayları"
$securityLogTitle.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$securityLogTitle.ForeColor = $textColor
$securityLogPanel.Controls.Add($securityLogTitle)

$securityLogText = New-Object System.Windows.Forms.TextBox
$securityLogText.Location = New-Object System.Drawing.Point(10, 40)
$securityLogText.Size = New-Object System.Drawing.Size(740, 130)
$securityLogText.Multiline = $true
$securityLogText.ReadOnly = $true
$securityLogText.ScrollBars = "Vertical"
$securityLogText.BackColor = [System.Drawing.Color]::White
$securityLogText.Font = New-Object System.Drawing.Font("Courier New", 8)
$securityLogPanel.Controls.Add($securityLogText)

$btnRefreshSecurityLog = New-Object System.Windows.Forms.Button
$btnRefreshSecurityLog.Location = New-Object System.Drawing.Point(670, 10)
$btnRefreshSecurityLog.Size = New-Object System.Drawing.Size(80, 25)
$btnRefreshSecurityLog.Text = "🔄 Yenile"
$btnRefreshSecurityLog.BackColor = $warningColor
$btnRefreshSecurityLog.ForeColor = [System.Drawing.Color]::White
$btnRefreshSecurityLog.FlatStyle = "Flat"
$btnRefreshSecurityLog.Font = New-Object System.Drawing.Font("Segoe UI", 8, [System.Drawing.FontStyle]::Bold)
$securityLogPanel.Controls.Add($btnRefreshSecurityLog)

# Sistem bilgilerini yükleme fonksiyonu
function Load-SystemInfo {
    try {
        $systemInfoText.Text = "Sistem bilgileri yükleniyor...`n"
        
        $computerInfo = Get-ComputerInfo
        $osInfo = Get-CimInstance -ClassName Win32_OperatingSystem
        $users = Get-LocalUser
        $groups = Get-LocalGroup
        $activeUsers = $users | Where-Object { $_.Enabled -eq $true }
        $adminUsers = @()
        
        try {
            $adminMembers = Get-LocalGroupMember -Group "Administrators"
            $adminUsers = $adminMembers | Where-Object { $_.ObjectClass -eq "User" }
        } catch { }
        
        $uptime = (Get-Date) - $osInfo.LastBootUpTime
        
        $info = @"
═══════════════════════════════════════
📊 SİSTEM ÖZETİ
═══════════════════════════════════════

🖥️  Bilgisayar Adı: $($computerInfo.CsName)
🏢  Çalışma Grubu/Domain: $($computerInfo.CsDomain)
💾  İşletim Sistemi: $($osInfo.Caption)
📦  Sürüm: $($osInfo.Version)
🔧  Mimari: $($osInfo.OSArchitecture)
⏰  Son Başlatma: $($osInfo.LastBootUpTime.ToString('dd.MM.yyyy HH:mm:ss'))
🕐  Çalışma Süresi: $($uptime.Days) gün, $($uptime.Hours) saat, $($uptime.Minutes) dakika

═══════════════════════════════════════
👥 KULLANICI İSTATİSTİKLERİ
═══════════════════════════════════════

📊 Toplam Kullanıcı: $($users.Count)
✅ Aktif Kullanıcı: $($activeUsers.Count)
❌ Pasif Kullanıcı: $(($users | Where-Object { $_.Enabled -eq $false }).Count)
🛡️ Yönetici Kullanıcı: $($adminUsers.Count)
🏷️ Toplam Grup: $($groups.Count)

═══════════════════════════════════════
💾 SİSTEM KAYNAKLARI
═══════════════════════════════════════

🧠 İşlemci: $($computerInfo.CsProcessors[0].Name)
💿 Toplam RAM: $([math]::Round($computerInfo.CsTotalPhysicalMemory / 1GB, 2)) GB
💽 Kullanılan RAM: $([math]::Round(($computerInfo.CsTotalPhysicalMemory - $osInfo.FreePhysicalMemory * 1KB) / 1GB, 2)) GB
🆓 Boş RAM: $([math]::Round($osInfo.FreePhysicalMemory * 1KB / 1GB, 2)) GB

Son Güncelleme: $(Get-Date -Format 'dd.MM.yyyy HH:mm:ss')
"@
        
        $systemInfoText.Text = $info
        
    } catch {
        $systemInfoText.Text = "Sistem bilgileri yüklenirken hata oluştu: " + $_.Exception.Message
    }
}

# Güvenlik günlüklerini yükleme fonksiyonu
function Load-SecurityLogs {
    try {
        $securityLogText.Text = "Güvenlik günlükleri yükleniyor...`n"
        
        # Son 24 saatteki güvenlik olaylarını al
        $startTime = (Get-Date).AddDays(-1)
        $securityEvents = @()
        
        try {
            # Başarılı oturum açma olayları (Event ID 4624)
            $logonEvents = Get-WinEvent -FilterHashtable @{LogName='Security'; ID=4624; StartTime=$startTime} -MaxEvents 10 -ErrorAction SilentlyContinue
            $securityEvents += $logonEvents | Select-Object TimeCreated, Id, @{Name='Type';Expression={'Başarılı Oturum Açma'}}, @{Name='User';Expression={($_.Properties[5].Value)}}
            
            # Başarısız oturum açma olayları (Event ID 4625)
            $failedLogonEvents = Get-WinEvent -FilterHashtable @{LogName='Security'; ID=4625; StartTime=$startTime} -MaxEvents 10 -ErrorAction SilentlyContinue
            $securityEvents += $failedLogonEvents | Select-Object TimeCreated, Id, @{Name='Type';Expression={'Başarısız Oturum Açma'}}, @{Name='User';Expression={($_.Properties[5].Value)}}
            
            # Kullanıcı oluşturma olayları (Event ID 4720)
            $userCreatedEvents = Get-WinEvent -FilterHashtable @{LogName='Security'; ID=4720; StartTime=$startTime} -MaxEvents 10 -ErrorAction SilentlyContinue
            $securityEvents += $userCreatedEvents | Select-Object TimeCreated, Id, @{Name='Type';Expression={'Kullanıcı Oluşturuldu'}}, @{Name='User';Expression={($_.Properties[0].Value)}}
            
        } catch { }
        
        $logText = "═══════════════════════════════════════════════════════════════════`n"
        $logText += "🔒 SON 24 SAATTEKİ GÜVENLİK OLAYLARI`n"
        $logText += "═══════════════════════════════════════════════════════════════════`n`n"
        
        if ($securityEvents.Count -gt 0) {
            $securityEvents = $securityEvents | Sort-Object TimeCreated -Descending | Select-Object -First 20
            
            foreach ($event in $securityEvents) {
                $time = $event.TimeCreated.ToString("dd.MM.yyyy HH:mm:ss")
                $type = $event.Type
                $user = $event.User
                $logText += "⏰ $time | $type | 👤 $user`n"
            }
        } else {
            $logText += "ℹ️ Son 24 saatte güvenlik olayı bulunamadı.`n"
        }
        
        $logText += "`n═══════════════════════════════════════════════════════════════════`n"
        $logText += "Son Güncelleme: $(Get-Date -Format 'dd.MM.yyyy HH:mm:ss')"
        
        $securityLogText.Text = $logText
        
    } catch {
        $securityLogText.Text = "Güvenlik günlükleri yüklenirken hata oluştu: " + $_.Exception.Message
    }
}

# Hızlı işlem butonları
$btnOpenUserMgmt.Add_Click({
    try { Start-Process "lusrmgr.msc" } catch { [System.Windows.Forms.MessageBox]::Show("Kullanıcı yönetimi açılamadı: " + $_.Exception.Message, "Hata") }
})

$btnOpenGroupMgmt.Add_Click({
    try { Start-Process "lusrmgr.msc" } catch { [System.Windows.Forms.MessageBox]::Show("Grup yönetimi açılamadı: " + $_.Exception.Message, "Hata") }
})

$btnOpenEventViewer.Add_Click({
    try { Start-Process "eventvwr.msc" } catch { [System.Windows.Forms.MessageBox]::Show("Olay görüntüleyicisi açılamadı: " + $_.Exception.Message, "Hata") }
})

$btnOpenServices.Add_Click({
    try { Start-Process "services.msc" } catch { [System.Windows.Forms.MessageBox]::Show("Hizmetler açılamadı: " + $_.Exception.Message, "Hata") }
})

$btnOpenNetworkAdapters.Add_Click({
    try { Start-Process "ncpa.cpl" } catch { [System.Windows.Forms.MessageBox]::Show("Ağ bağlantıları açılamadı: " + $_.Exception.Message, "Hata") }
})

$btnOpenRegistry.Add_Click({
    $result = [System.Windows.Forms.MessageBox]::Show("Kayıt defteri editörü açılacak. Bu işlem sistem güvenliği için dikkatli kullanılmalıdır. Devam etmek istiyorsanız 'Evet'i tıklayın.", "Uyarı", [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning)
    if ($result -eq [System.Windows.Forms.DialogResult]::Yes) {
        try { Start-Process "regedit.exe" } catch { [System.Windows.Forms.MessageBox]::Show("Kayıt defteri editörü açılamadı: " + $_.Exception.Message, "Hata") }
    }
})

# Yenileme butonları
$btnRefreshSystemInfo.Add_Click({
    Load-SystemInfo
})

$btnRefreshSecurityLog.Add_Click({
    Load-SecurityLogs
})

# İlk yüklemede sistem bilgilerini ve günlükleri yükle
Load-SystemInfo
Load-SecurityLogs

# Form'u göster
$form.ShowDialog()
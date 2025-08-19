# Windows Server User Management Tool - Fixed Version
# ASCII compatible version without emoji and special characters

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Modern colors
$primaryColor = [System.Drawing.Color]::FromArgb(41, 128, 185)
$secondaryColor = [System.Drawing.Color]::FromArgb(52, 152, 219)
$successColor = [System.Drawing.Color]::FromArgb(39, 174, 96)
$warningColor = [System.Drawing.Color]::FromArgb(230, 126, 34)
$backgroundColor = [System.Drawing.Color]::FromArgb(236, 240, 241)
$cardColor = [System.Drawing.Color]::White
$textColor = [System.Drawing.Color]::FromArgb(44, 62, 80)

# Password generation function
function Generate-RandomPassword {
    param([int]$Length = 12)
    
    $uppercase = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    $lowercase = "abcdefghijklmnopqrstuvwxyz"
    $numbers = "0123456789"
    $symbols = "!@#$%^&*"
    
    $allChars = $uppercase + $lowercase + $numbers + $symbols
    
    # At least one character from each category
    $password = ""
    $password += $uppercase[(Get-Random -Maximum $uppercase.Length)]
    $password += $lowercase[(Get-Random -Maximum $lowercase.Length)]
    $password += $numbers[(Get-Random -Maximum $numbers.Length)]
    $password += $symbols[(Get-Random -Maximum $symbols.Length)]
    
    # Add remaining characters randomly
    for ($i = 4; $i -lt $Length; $i++) {
        $password += $allChars[(Get-Random -Maximum $allChars.Length)]
    }
    
    # Shuffle password
    $passwordArray = $password.ToCharArray()
    for ($i = 0; $i -lt $passwordArray.Length; $i++) {
        $randomIndex = Get-Random -Maximum $passwordArray.Length
        $temp = $passwordArray[$i]
        $passwordArray[$i] = $passwordArray[$randomIndex]
        $passwordArray[$randomIndex] = $temp
    }
    
    return -join $passwordArray
}

# Main form
$form = New-Object System.Windows.Forms.Form
$form.Text = "Windows Server User Management"
$form.Size = New-Object System.Drawing.Size(950, 850)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedSingle"
$form.MaximizeBox = $false
$form.BackColor = $backgroundColor
$form.Font = New-Object System.Drawing.Font("Segoe UI", 10)

# Title panel
$titlePanel = New-Object System.Windows.Forms.Panel
$titlePanel.Location = New-Object System.Drawing.Point(0, 0)
$titlePanel.Size = New-Object System.Drawing.Size(950, 60)
$titlePanel.BackColor = $primaryColor
$form.Controls.Add($titlePanel)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Location = New-Object System.Drawing.Point(20, 15)
$titleLabel.Size = New-Object System.Drawing.Size(500, 30)
$titleLabel.Text = "Windows Server User Management"
$titleLabel.ForeColor = [System.Drawing.Color]::White
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titlePanel.Controls.Add($titleLabel)

# Tab control
$tabControl = New-Object System.Windows.Forms.TabControl
$tabControl.Location = New-Object System.Drawing.Point(20, 80)
$tabControl.Size = New-Object System.Drawing.Size(900, 750)
$tabControl.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$form.Controls.Add($tabControl)

# Create User tab
$tabCreateUser = New-Object System.Windows.Forms.TabPage
$tabCreateUser.Text = "Kullanici Olustur"
$tabCreateUser.BackColor = $backgroundColor
$tabControl.TabPages.Add($tabCreateUser)

# User Management tab (User List)
$tabUserMgmt = New-Object System.Windows.Forms.TabPage
$tabUserMgmt.Text = "Kullanici Yonetimi"
$tabUserMgmt.BackColor = $backgroundColor
$tabControl.TabPages.Add($tabUserMgmt)

# USER MANAGEMENT TAB SETUP (User List)
# Main panel for user management
$userMgmtMainPanel = New-Object System.Windows.Forms.Panel
$userMgmtMainPanel.Location = New-Object System.Drawing.Point(20, 20)
$userMgmtMainPanel.Size = New-Object System.Drawing.Size(820, 680)
$userMgmtMainPanel.BackColor = $cardColor
$userMgmtMainPanel.BorderStyle = "None"
$tabUserMgmt.Controls.Add($userMgmtMainPanel)

# Title label
$lblUserManagement = New-Object System.Windows.Forms.Label
$lblUserManagement.Location = New-Object System.Drawing.Point(20, 20)
$lblUserManagement.Size = New-Object System.Drawing.Size(400, 30)
$lblUserManagement.Text = "Sistem Kullanicilari (3 kullanici)"
$lblUserManagement.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
$lblUserManagement.ForeColor = $textColor
$userMgmtMainPanel.Controls.Add($lblUserManagement)

# Refresh button
$btnRefreshUsers = New-Object System.Windows.Forms.Button
$btnRefreshUsers.Location = New-Object System.Drawing.Point(710, 15)
$btnRefreshUsers.Size = New-Object System.Drawing.Size(90, 35)
$btnRefreshUsers.Text = "Yenile"
$btnRefreshUsers.BackColor = $secondaryColor
$btnRefreshUsers.ForeColor = [System.Drawing.Color]::White
$btnRefreshUsers.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
$btnRefreshUsers.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$userMgmtMainPanel.Controls.Add($btnRefreshUsers)

# DataGridView for user list
$dataGridUsers = New-Object System.Windows.Forms.DataGridView
$dataGridUsers.Location = New-Object System.Drawing.Point(20, 70)
$dataGridUsers.Size = New-Object System.Drawing.Size(780, 450)
$dataGridUsers.BackgroundColor = [System.Drawing.Color]::White
$dataGridUsers.BorderStyle = [System.Windows.Forms.BorderStyle]::FixedSingle
$dataGridUsers.CellBorderStyle = [System.Windows.Forms.DataGridViewCellBorderStyle]::Single
$dataGridUsers.ColumnHeadersDefaultCellStyle.BackColor = $primaryColor
$dataGridUsers.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::White
$dataGridUsers.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$dataGridUsers.ColumnHeadersHeight = 35
$dataGridUsers.EnableHeadersVisualStyles = $false
$dataGridUsers.AllowUserToAddRows = $false
$dataGridUsers.AllowUserToDeleteRows = $false
$dataGridUsers.ReadOnly = $true
$dataGridUsers.SelectionMode = [System.Windows.Forms.DataGridViewSelectionMode]::FullRowSelect
$dataGridUsers.MultiSelect = $false
$dataGridUsers.AutoSizeColumnsMode = [System.Windows.Forms.DataGridViewAutoSizeColumnsMode]::Fill
$dataGridUsers.AlternatingRowsDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(248, 249, 250)
$dataGridUsers.DefaultCellStyle.SelectionBackColor = $primaryColor
$dataGridUsers.DefaultCellStyle.SelectionForeColor = [System.Drawing.Color]::White
$dataGridUsers.RowHeadersVisible = $false
$dataGridUsers.GridColor = [System.Drawing.Color]::FromArgb(220, 220, 220)
$userMgmtMainPanel.Controls.Add($dataGridUsers)

# Add columns
$dataGridUsers.Columns.Add("Username", "Kullanici Adi")
$dataGridUsers.Columns.Add("FullName", "Tam Ad") 
$dataGridUsers.Columns.Add("Description", "Aciklama")
$dataGridUsers.Columns.Add("Status", "Durum")
$dataGridUsers.Columns.Add("LastLogon", "Son Giris")
$dataGridUsers.Columns.Add("PasswordAge", "Sifre Suresi")

# Set column widths
$dataGridUsers.Columns[0].Width = 130  # Username
$dataGridUsers.Columns[1].Width = 150  # Full Name
$dataGridUsers.Columns[2].Width = 200  # Description
$dataGridUsers.Columns[3].Width = 80   # Status
$dataGridUsers.Columns[4].Width = 130  # Last Logon
$dataGridUsers.Columns[5].Width = 90   # Password Age

# Action buttons panel
$actionButtonsPanel = New-Object System.Windows.Forms.Panel
$actionButtonsPanel.Location = New-Object System.Drawing.Point(20, 540)
$actionButtonsPanel.Size = New-Object System.Drawing.Size(780, 60)
$actionButtonsPanel.BackColor = $backgroundColor
$userMgmtMainPanel.Controls.Add($actionButtonsPanel)

# Delete User button
$btnDeleteUser = New-Object System.Windows.Forms.Button
$btnDeleteUser.Location = New-Object System.Drawing.Point(20, 15)
$btnDeleteUser.Size = New-Object System.Drawing.Size(140, 40)
$btnDeleteUser.Text = "Kullanici Sil"
$btnDeleteUser.BackColor = [System.Drawing.Color]::FromArgb(231, 76, 60)
$btnDeleteUser.ForeColor = [System.Drawing.Color]::White
$btnDeleteUser.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
$btnDeleteUser.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$actionButtonsPanel.Controls.Add($btnDeleteUser)

# Edit User button
$btnEditUser = New-Object System.Windows.Forms.Button
$btnEditUser.Location = New-Object System.Drawing.Point(180, 15)
$btnEditUser.Size = New-Object System.Drawing.Size(140, 40)
$btnEditUser.Text = "Kullanici Duzenle"
$btnEditUser.BackColor = $warningColor
$btnEditUser.ForeColor = [System.Drawing.Color]::White
$btnEditUser.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
$btnEditUser.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$actionButtonsPanel.Controls.Add($btnEditUser)

# Reset Password button
$btnResetPassword = New-Object System.Windows.Forms.Button
$btnResetPassword.Location = New-Object System.Drawing.Point(340, 15)
$btnResetPassword.Size = New-Object System.Drawing.Size(140, 40)
$btnResetPassword.Text = "Sifre Sifirla"
$btnResetPassword.BackColor = $primaryColor
$btnResetPassword.ForeColor = [System.Drawing.Color]::White
$btnResetPassword.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
$btnResetPassword.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$actionButtonsPanel.Controls.Add($btnResetPassword)

# Change Status button
$btnChangeStatus = New-Object System.Windows.Forms.Button
$btnChangeStatus.Location = New-Object System.Drawing.Point(500, 15)
$btnChangeStatus.Size = New-Object System.Drawing.Size(140, 40)
$btnChangeStatus.Text = "Durum Degistir"
$btnChangeStatus.BackColor = $successColor
$btnChangeStatus.ForeColor = [System.Drawing.Color]::White
$btnChangeStatus.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
$btnChangeStatus.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$actionButtonsPanel.Controls.Add($btnChangeStatus)

# Group Management tab
$tabGroupMgmt = New-Object System.Windows.Forms.TabPage
$tabGroupMgmt.Text = "Group Management"
$tabGroupMgmt.BackColor = $backgroundColor
$tabControl.TabPages.Add($tabGroupMgmt)

# System Monitor tab
$tabSystemMonitor = New-Object System.Windows.Forms.TabPage
$tabSystemMonitor.Text = "System Monitor"
$tabSystemMonitor.BackColor = $backgroundColor
$tabControl.TabPages.Add($tabSystemMonitor)

# Bulk Operations tab
$tabBulkOps = New-Object System.Windows.Forms.TabPage
$tabBulkOps.Text = "Bulk Operations"
$tabBulkOps.BackColor = $backgroundColor
$tabControl.TabPages.Add($tabBulkOps)

# Settings tab
$tabSettings = New-Object System.Windows.Forms.TabPage
$tabSettings.Text = "Settings"
$tabSettings.BackColor = $backgroundColor
$tabControl.TabPages.Add($tabSettings)

# Main container panel
$mainPanel = New-Object System.Windows.Forms.Panel
$mainPanel.Location = New-Object System.Drawing.Point(10, 10)
$mainPanel.Size = New-Object System.Drawing.Size(820, 680)
$mainPanel.BackColor = $cardColor
$mainPanel.BorderStyle = "None"
$tabCreateUser.Controls.Add($mainPanel)

# Shadow effect border panel
$borderPanel = New-Object System.Windows.Forms.Panel
$borderPanel.Location = New-Object System.Drawing.Point(8, 8)
$borderPanel.Size = New-Object System.Drawing.Size(824, 604)
$borderPanel.BackColor = [System.Drawing.Color]::FromArgb(189, 195, 199)
$tabCreateUser.Controls.Add($borderPanel)
$borderPanel.SendToBack()

# User info section
$userInfoLabel = New-Object System.Windows.Forms.Label
$userInfoLabel.Location = New-Object System.Drawing.Point(30, 20)
$userInfoLabel.Size = New-Object System.Drawing.Size(200, 25)
$userInfoLabel.Text = "User Information"
$userInfoLabel.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$userInfoLabel.ForeColor = $textColor
$mainPanel.Controls.Add($userInfoLabel)

# Username
$usernameLabel = New-Object System.Windows.Forms.Label
$usernameLabel.Location = New-Object System.Drawing.Point(30, 60)
$usernameLabel.Size = New-Object System.Drawing.Size(120, 23)
$usernameLabel.Text = "Username:"
$usernameLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$usernameLabel.ForeColor = $textColor
$mainPanel.Controls.Add($usernameLabel)

$textboxUsername = New-Object System.Windows.Forms.TextBox
$textboxUsername.Location = New-Object System.Drawing.Point(160, 58)
$textboxUsername.Size = New-Object System.Drawing.Size(200, 25)
$textboxUsername.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$mainPanel.Controls.Add($textboxUsername)

# Password
$passwordLabel = New-Object System.Windows.Forms.Label
$passwordLabel.Location = New-Object System.Drawing.Point(30, 95)
$passwordLabel.Size = New-Object System.Drawing.Size(120, 23)
$passwordLabel.Text = "Password:"
$passwordLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$passwordLabel.ForeColor = $textColor
$mainPanel.Controls.Add($passwordLabel)

$textboxPassword = New-Object System.Windows.Forms.TextBox
$textboxPassword.Location = New-Object System.Drawing.Point(160, 93)
$textboxPassword.Size = New-Object System.Drawing.Size(200, 25)
$textboxPassword.UseSystemPasswordChar = $true
$textboxPassword.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$mainPanel.Controls.Add($textboxPassword)

# Generate password button
$buttonGeneratePassword = New-Object System.Windows.Forms.Button
$buttonGeneratePassword.Location = New-Object System.Drawing.Point(370, 93)
$buttonGeneratePassword.Size = New-Object System.Drawing.Size(120, 25)
$buttonGeneratePassword.Text = "Generate"
$buttonGeneratePassword.BackColor = $secondaryColor
$buttonGeneratePassword.ForeColor = [System.Drawing.Color]::White
$buttonGeneratePassword.FlatStyle = "Flat"
$buttonGeneratePassword.FlatAppearance.BorderSize = 0
$buttonGeneratePassword.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$buttonGeneratePassword.Cursor = "Hand"
$mainPanel.Controls.Add($buttonGeneratePassword)

# Full name
$fullNameLabel = New-Object System.Windows.Forms.Label
$fullNameLabel.Location = New-Object System.Drawing.Point(30, 130)
$fullNameLabel.Size = New-Object System.Drawing.Size(120, 23)
$fullNameLabel.Text = "Full Name:"
$fullNameLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$fullNameLabel.ForeColor = $textColor
$mainPanel.Controls.Add($fullNameLabel)

$textboxFullName = New-Object System.Windows.Forms.TextBox
$textboxFullName.Location = New-Object System.Drawing.Point(160, 128)
$textboxFullName.Size = New-Object System.Drawing.Size(200, 25)
$textboxFullName.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$mainPanel.Controls.Add($textboxFullName)

# Description
$descriptionLabel = New-Object System.Windows.Forms.Label
$descriptionLabel.Location = New-Object System.Drawing.Point(30, 165)
$descriptionLabel.Size = New-Object System.Drawing.Size(120, 23)
$descriptionLabel.Text = "Description:"
$descriptionLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$descriptionLabel.ForeColor = $textColor
$mainPanel.Controls.Add($descriptionLabel)

$textboxDescription = New-Object System.Windows.Forms.TextBox
$textboxDescription.Location = New-Object System.Drawing.Point(160, 163)
$textboxDescription.Size = New-Object System.Drawing.Size(200, 50)
$textboxDescription.Multiline = $true
$textboxDescription.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$mainPanel.Controls.Add($textboxDescription)

# Password never expires checkbox
$checkboxPasswordNeverExpires = New-Object System.Windows.Forms.CheckBox
$checkboxPasswordNeverExpires.Location = New-Object System.Drawing.Point(30, 225)
$checkboxPasswordNeverExpires.Size = New-Object System.Drawing.Size(200, 23)
$checkboxPasswordNeverExpires.Text = "Password never expires"
$checkboxPasswordNeverExpires.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$checkboxPasswordNeverExpires.ForeColor = $textColor
$mainPanel.Controls.Add($checkboxPasswordNeverExpires)

# Group memberships section
$groupMembershipLabel = New-Object System.Windows.Forms.Label
$groupMembershipLabel.Location = New-Object System.Drawing.Point(30, 255)
$groupMembershipLabel.Size = New-Object System.Drawing.Size(150, 25)
$groupMembershipLabel.Text = "Group Memberships:"
$groupMembershipLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$groupMembershipLabel.ForeColor = $textColor
$mainPanel.Controls.Add($groupMembershipLabel)

# Group checkboxes panel
$groupCheckboxPanel = New-Object System.Windows.Forms.Panel
$groupCheckboxPanel.Location = New-Object System.Drawing.Point(30, 285)
$groupCheckboxPanel.Size = New-Object System.Drawing.Size(400, 120)
$groupCheckboxPanel.BorderStyle = "FixedSingle"
$groupCheckboxPanel.BackColor = [System.Drawing.Color]::FromArgb(250, 250, 250)
$mainPanel.Controls.Add($groupCheckboxPanel)

# Common group checkboxes
$chkAdministrators = New-Object System.Windows.Forms.CheckBox
$chkAdministrators.Location = New-Object System.Drawing.Point(10, 10)
$chkAdministrators.Size = New-Object System.Drawing.Size(380, 25)
$chkAdministrators.Text = "Administrators grubuna ekle"
$chkAdministrators.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$chkAdministrators.ForeColor = $textColor
$groupCheckboxPanel.Controls.Add($chkAdministrators)

$chkRemoteDesktopUsers = New-Object System.Windows.Forms.CheckBox
$chkRemoteDesktopUsers.Location = New-Object System.Drawing.Point(10, 35)
$chkRemoteDesktopUsers.Size = New-Object System.Drawing.Size(380, 25)
$chkRemoteDesktopUsers.Text = "Remote Desktop Users grubuna ekle"
$chkRemoteDesktopUsers.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$chkRemoteDesktopUsers.ForeColor = $textColor
$groupCheckboxPanel.Controls.Add($chkRemoteDesktopUsers)

$chkPowerUsers = New-Object System.Windows.Forms.CheckBox
$chkPowerUsers.Location = New-Object System.Drawing.Point(10, 60)
$chkPowerUsers.Size = New-Object System.Drawing.Size(380, 25)
$chkPowerUsers.Text = "Power Users grubuna ekle"
$chkPowerUsers.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$chkPowerUsers.ForeColor = $textColor
$groupCheckboxPanel.Controls.Add($chkPowerUsers)

$chkPasswordNeverExpires = New-Object System.Windows.Forms.CheckBox
$chkPasswordNeverExpires.Location = New-Object System.Drawing.Point(10, 85)
$chkPasswordNeverExpires.Size = New-Object System.Drawing.Size(380, 25)
$chkPasswordNeverExpires.Text = "Şifre asla sona ermesin"
$chkPasswordNeverExpires.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$chkPasswordNeverExpires.ForeColor = $textColor
$groupCheckboxPanel.Controls.Add($chkPasswordNeverExpires)

# Create user button
$buttonCreateUser = New-Object System.Windows.Forms.Button
$buttonCreateUser.Location = New-Object System.Drawing.Point(30, 420)
$buttonCreateUser.Size = New-Object System.Drawing.Size(150, 40)
$buttonCreateUser.Text = "Create User"
$buttonCreateUser.BackColor = $successColor
$buttonCreateUser.ForeColor = [System.Drawing.Color]::White
$buttonCreateUser.FlatStyle = "Flat"
$buttonCreateUser.FlatAppearance.BorderSize = 0
$buttonCreateUser.Font = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
$buttonCreateUser.Cursor = "Hand"
$mainPanel.Controls.Add($buttonCreateUser)

# Result panel
$resultPanel = New-Object System.Windows.Forms.Panel
$resultPanel.Location = New-Object System.Drawing.Point(30, 480)
$resultPanel.Size = New-Object System.Drawing.Size(750, 180)
$resultPanel.BackColor = [System.Drawing.Color]::FromArgb(250, 250, 250)
$resultPanel.BorderStyle = "FixedSingle"
$mainPanel.Controls.Add($resultPanel)

$labelResult = New-Object System.Windows.Forms.Label
$labelResult.Location = New-Object System.Drawing.Point(10, 5)
$labelResult.Size = New-Object System.Drawing.Size(150, 25)
$labelResult.Text = "Operation Result"
$labelResult.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$labelResult.ForeColor = $textColor
$resultPanel.Controls.Add($labelResult)

$textboxResult = New-Object System.Windows.Forms.RichTextBox
$textboxResult.Location = New-Object System.Drawing.Point(10, 30)
$textboxResult.Size = New-Object System.Drawing.Size(730, 210)
$textboxResult.ReadOnly = $true
$textboxResult.Font = New-Object System.Drawing.Font("Consolas", 9)
$textboxResult.BackColor = [System.Drawing.Color]::White
$textboxResult.ForeColor = $textColor
$resultPanel.Controls.Add($textboxResult)

# ===== GROUP MANAGEMENT TAB CONTENT =====
$groupPanel = New-Object System.Windows.Forms.Panel
$groupPanel.Location = New-Object System.Drawing.Point(10, 10)
$groupPanel.Size = New-Object System.Drawing.Size(820, 600)
$groupPanel.BackColor = $cardColor
$tabGroupMgmt.Controls.Add($groupPanel)

$lblGroupManagement = New-Object System.Windows.Forms.Label
$lblGroupManagement.Location = New-Object System.Drawing.Point(20, 20)
$lblGroupManagement.Size = New-Object System.Drawing.Size(200, 25)
$lblGroupManagement.Text = "Group Management"
$lblGroupManagement.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$lblGroupManagement.ForeColor = $textColor
$groupPanel.Controls.Add($lblGroupManagement)

# Group list
$groupListView = New-Object System.Windows.Forms.ListView
$groupListView.Location = New-Object System.Drawing.Point(20, 60)
$groupListView.Size = New-Object System.Drawing.Size(300, 400)
$groupListView.View = 'Details'
$groupListView.FullRowSelect = $true
$groupListView.GridLines = $true
$groupPanel.Controls.Add($groupListView)

[void]$groupListView.Columns.Add("Group Name", 150)
[void]$groupListView.Columns.Add("Description", 140)

# Group members list
$lblMembers = New-Object System.Windows.Forms.Label
$lblMembers.Location = New-Object System.Drawing.Point(350, 60)
$lblMembers.Size = New-Object System.Drawing.Size(200, 25)
$lblMembers.Text = "Group Members:"
$lblMembers.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$groupPanel.Controls.Add($lblMembers)

$memberListView = New-Object System.Windows.Forms.ListView
$memberListView.Location = New-Object System.Drawing.Point(350, 90)
$memberListView.Size = New-Object System.Drawing.Size(300, 300)
$memberListView.View = 'Details'
$memberListView.FullRowSelect = $true
$memberListView.GridLines = $true
$groupPanel.Controls.Add($memberListView)

[void]$memberListView.Columns.Add("Member Name", 180)
[void]$memberListView.Columns.Add("Type", 110)

# Refresh groups button
$btnRefreshGroups = New-Object System.Windows.Forms.Button
$btnRefreshGroups.Location = New-Object System.Drawing.Point(20, 470)
$btnRefreshGroups.Size = New-Object System.Drawing.Size(100, 30)
$btnRefreshGroups.Text = "Refresh Groups"
$btnRefreshGroups.BackColor = $primaryColor
$btnRefreshGroups.ForeColor = [System.Drawing.Color]::White
$btnRefreshGroups.FlatStyle = 'Flat'
$groupPanel.Controls.Add($btnRefreshGroups)

# ===== SYSTEM MONITOR TAB CONTENT =====
$systemPanel = New-Object System.Windows.Forms.Panel
$systemPanel.Location = New-Object System.Drawing.Point(10, 10)
$systemPanel.Size = New-Object System.Drawing.Size(870, 720)
$systemPanel.BackColor = $cardColor
$tabSystemMonitor.Controls.Add($systemPanel)

# Main title
$lblSystemTitle = New-Object System.Windows.Forms.Label
$lblSystemTitle.Location = New-Object System.Drawing.Point(20, 15)
$lblSystemTitle.Size = New-Object System.Drawing.Size(400, 30)
$lblSystemTitle.Text = "Sistem Durumu ve Gunlukler"
$lblSystemTitle.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
$lblSystemTitle.ForeColor = $textColor
$systemPanel.Controls.Add($lblSystemTitle)

# Left side - System Info
$leftPanel = New-Object System.Windows.Forms.Panel
$leftPanel.Location = New-Object System.Drawing.Point(20, 60)
$leftPanel.Size = New-Object System.Drawing.Size(400, 300)
$leftPanel.BorderStyle = "FixedSingle"
$leftPanel.BackColor = [System.Drawing.Color]::FromArgb(250, 250, 250)
$systemPanel.Controls.Add($leftPanel)

$lblSystemInfo = New-Object System.Windows.Forms.Label
$lblSystemInfo.Location = New-Object System.Drawing.Point(10, 5)
$lblSystemInfo.Size = New-Object System.Drawing.Size(150, 25)
$lblSystemInfo.Text = "Sistem Ozeti"
$lblSystemInfo.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$leftPanel.Controls.Add($lblSystemInfo)

$btnRefreshSystem = New-Object System.Windows.Forms.Button
$btnRefreshSystem.Location = New-Object System.Drawing.Point(300, 5)
$btnRefreshSystem.Size = New-Object System.Drawing.Size(80, 25)
$btnRefreshSystem.Text = "Yenile"
$btnRefreshSystem.BackColor = $primaryColor
$btnRefreshSystem.ForeColor = [System.Drawing.Color]::White
$btnRefreshSystem.FlatStyle = 'Flat'
$leftPanel.Controls.Add($btnRefreshSystem)

$txtSystemInfo = New-Object System.Windows.Forms.TextBox
$txtSystemInfo.Location = New-Object System.Drawing.Point(10, 35)
$txtSystemInfo.Size = New-Object System.Drawing.Size(370, 250)
$txtSystemInfo.Multiline = $true
$txtSystemInfo.ScrollBars = 'Vertical'
$txtSystemInfo.ReadOnly = $true
$txtSystemInfo.Font = New-Object System.Drawing.Font("Consolas", 8)
$txtSystemInfo.BackColor = [System.Drawing.Color]::White
$leftPanel.Controls.Add($txtSystemInfo)

# Right side - Quick Actions
$rightPanel = New-Object System.Windows.Forms.Panel
$rightPanel.Location = New-Object System.Drawing.Point(440, 60)
$rightPanel.Size = New-Object System.Drawing.Size(400, 300)
$rightPanel.BorderStyle = "FixedSingle"
$rightPanel.BackColor = [System.Drawing.Color]::FromArgb(250, 250, 250)
$systemPanel.Controls.Add($rightPanel)

$lblQuickActions = New-Object System.Windows.Forms.Label
$lblQuickActions.Location = New-Object System.Drawing.Point(10, 5)
$lblQuickActions.Size = New-Object System.Drawing.Size(150, 25)
$lblQuickActions.Text = "Hizli Islemler"
$lblQuickActions.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$rightPanel.Controls.Add($lblQuickActions)

# Quick action buttons
$btnUserMgmt = New-Object System.Windows.Forms.Button
$btnUserMgmt.Location = New-Object System.Drawing.Point(20, 40)
$btnUserMgmt.Size = New-Object System.Drawing.Size(160, 35)
$btnUserMgmt.Text = "Kullanici Yonetimi"
$btnUserMgmt.BackColor = $primaryColor
$btnUserMgmt.ForeColor = [System.Drawing.Color]::White
$btnUserMgmt.FlatStyle = 'Flat'
$rightPanel.Controls.Add($btnUserMgmt)

$btnGroupMgmt = New-Object System.Windows.Forms.Button
$btnGroupMgmt.Location = New-Object System.Drawing.Point(200, 40)
$btnGroupMgmt.Size = New-Object System.Drawing.Size(160, 35)
$btnGroupMgmt.Text = "Grup Yonetimi"
$btnGroupMgmt.BackColor = $primaryColor
$btnGroupMgmt.ForeColor = [System.Drawing.Color]::White
$btnGroupMgmt.FlatStyle = 'Flat'
$rightPanel.Controls.Add($btnGroupMgmt)

$btnEventViewer = New-Object System.Windows.Forms.Button
$btnEventViewer.Location = New-Object System.Drawing.Point(20, 85)
$btnEventViewer.Size = New-Object System.Drawing.Size(160, 35)
$btnEventViewer.Text = "Olay Goruntüleyici"
$btnEventViewer.BackColor = [System.Drawing.Color]::FromArgb(230, 126, 34)
$btnEventViewer.ForeColor = [System.Drawing.Color]::White
$btnEventViewer.FlatStyle = 'Flat'
$rightPanel.Controls.Add($btnEventViewer)

$btnServices = New-Object System.Windows.Forms.Button
$btnServices.Location = New-Object System.Drawing.Point(200, 85)
$btnServices.Size = New-Object System.Drawing.Size(160, 35)
$btnServices.Text = "Hizmetler"
$btnServices.BackColor = [System.Drawing.Color]::FromArgb(39, 174, 96)
$btnServices.ForeColor = [System.Drawing.Color]::White
$btnServices.FlatStyle = 'Flat'
$rightPanel.Controls.Add($btnServices)

$btnNetworkConn = New-Object System.Windows.Forms.Button
$btnNetworkConn.Location = New-Object System.Drawing.Point(20, 130)
$btnNetworkConn.Size = New-Object System.Drawing.Size(160, 35)
$btnNetworkConn.Text = "Ag Baglantilari"
$btnNetworkConn.BackColor = [System.Drawing.Color]::FromArgb(155, 89, 182)
$btnNetworkConn.ForeColor = [System.Drawing.Color]::White
$btnNetworkConn.FlatStyle = 'Flat'
$rightPanel.Controls.Add($btnNetworkConn)

$btnRegistry = New-Object System.Windows.Forms.Button
$btnRegistry.Location = New-Object System.Drawing.Point(200, 130)
$btnRegistry.Size = New-Object System.Drawing.Size(160, 35)
$btnRegistry.Text = "Kayit Defteri"
$btnRegistry.BackColor = [System.Drawing.Color]::FromArgb(231, 76, 60)
$btnRegistry.ForeColor = [System.Drawing.Color]::White
$btnRegistry.FlatStyle = 'Flat'
$rightPanel.Controls.Add($btnRegistry)

# Bottom section - Security Events
$securityPanel = New-Object System.Windows.Forms.Panel
$securityPanel.Location = New-Object System.Drawing.Point(20, 380)
$securityPanel.Size = New-Object System.Drawing.Size(820, 320)
$securityPanel.BorderStyle = "FixedSingle"
$securityPanel.BackColor = [System.Drawing.Color]::FromArgb(250, 250, 250)
$systemPanel.Controls.Add($securityPanel)

$lblSecurityEvents = New-Object System.Windows.Forms.Label
$lblSecurityEvents.Location = New-Object System.Drawing.Point(10, 5)
$lblSecurityEvents.Size = New-Object System.Drawing.Size(200, 25)
$lblSecurityEvents.Text = "Son Guvenlik Olaylari"
$lblSecurityEvents.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$securityPanel.Controls.Add($lblSecurityEvents)

$btnRefreshEvents = New-Object System.Windows.Forms.Button
$btnRefreshEvents.Location = New-Object System.Drawing.Point(720, 5)
$btnRefreshEvents.Size = New-Object System.Drawing.Size(80, 25)
$btnRefreshEvents.Text = "Yenile"
$btnRefreshEvents.BackColor = $primaryColor
$btnRefreshEvents.ForeColor = [System.Drawing.Color]::White
$btnRefreshEvents.FlatStyle = 'Flat'
$securityPanel.Controls.Add($btnRefreshEvents)

$txtSecurityEvents = New-Object System.Windows.Forms.TextBox
$txtSecurityEvents.Location = New-Object System.Drawing.Point(10, 35)
$txtSecurityEvents.Size = New-Object System.Drawing.Size(790, 270)
$txtSecurityEvents.Multiline = $true
$txtSecurityEvents.ScrollBars = 'Vertical'
$txtSecurityEvents.ReadOnly = $true
$txtSecurityEvents.Font = New-Object System.Drawing.Font("Consolas", 8)
$txtSecurityEvents.BackColor = [System.Drawing.Color]::White
$securityPanel.Controls.Add($txtSecurityEvents)

# ===== BULK OPERATIONS TAB CONTENT =====
$bulkPanel = New-Object System.Windows.Forms.Panel
$bulkPanel.Location = New-Object System.Drawing.Point(10, 10)
$bulkPanel.Size = New-Object System.Drawing.Size(820, 600)
$bulkPanel.BackColor = $cardColor
$tabBulkOps.Controls.Add($bulkPanel)

$lblBulkOps = New-Object System.Windows.Forms.Label
$lblBulkOps.Location = New-Object System.Drawing.Point(20, 20)
$lblBulkOps.Size = New-Object System.Drawing.Size(200, 25)
$lblBulkOps.Text = "Bulk User Operations"
$lblBulkOps.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$lblBulkOps.ForeColor = $textColor
$bulkPanel.Controls.Add($lblBulkOps)

$lblCsvImport = New-Object System.Windows.Forms.Label
$lblCsvImport.Location = New-Object System.Drawing.Point(20, 60)
$lblCsvImport.Size = New-Object System.Drawing.Size(200, 25)
$lblCsvImport.Text = "Import Users from CSV:"
$lblCsvImport.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$bulkPanel.Controls.Add($lblCsvImport)

$txtCsvPath = New-Object System.Windows.Forms.TextBox
$txtCsvPath.Location = New-Object System.Drawing.Point(20, 90)
$txtCsvPath.Size = New-Object System.Drawing.Size(400, 25)
$bulkPanel.Controls.Add($txtCsvPath)

$btnBrowseCsv = New-Object System.Windows.Forms.Button
$btnBrowseCsv.Location = New-Object System.Drawing.Point(430, 90)
$btnBrowseCsv.Size = New-Object System.Drawing.Size(80, 25)
$btnBrowseCsv.Text = "Browse"
$btnBrowseCsv.BackColor = $secondaryColor
$btnBrowseCsv.ForeColor = [System.Drawing.Color]::White
$btnBrowseCsv.FlatStyle = 'Flat'
$bulkPanel.Controls.Add($btnBrowseCsv)

$btnImportCsv = New-Object System.Windows.Forms.Button
$btnImportCsv.Location = New-Object System.Drawing.Point(520, 90)
$btnImportCsv.Size = New-Object System.Drawing.Size(100, 25)
$btnImportCsv.Text = "Import CSV"
$btnImportCsv.BackColor = $successColor
$btnImportCsv.ForeColor = [System.Drawing.Color]::White
$btnImportCsv.FlatStyle = 'Flat'
$bulkPanel.Controls.Add($btnImportCsv)

$txtBulkResults = New-Object System.Windows.Forms.TextBox
$txtBulkResults.Location = New-Object System.Drawing.Point(20, 130)
$txtBulkResults.Size = New-Object System.Drawing.Size(780, 350)
$txtBulkResults.Multiline = $true
$txtBulkResults.ScrollBars = 'Vertical'
$txtBulkResults.ReadOnly = $true
$txtBulkResults.Font = New-Object System.Drawing.Font("Consolas", 9)
$bulkPanel.Controls.Add($txtBulkResults)

# ===== SETTINGS TAB CONTENT =====
$settingsPanel = New-Object System.Windows.Forms.Panel
$settingsPanel.Location = New-Object System.Drawing.Point(10, 10)
$settingsPanel.Size = New-Object System.Drawing.Size(820, 600)
$settingsPanel.BackColor = $cardColor
$tabSettings.Controls.Add($settingsPanel)

$lblSettings = New-Object System.Windows.Forms.Label
$lblSettings.Location = New-Object System.Drawing.Point(20, 20)
$lblSettings.Size = New-Object System.Drawing.Size(200, 25)
$lblSettings.Text = "Application Settings"
$lblSettings.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$lblSettings.ForeColor = $textColor
$settingsPanel.Controls.Add($lblSettings)

$lblVersion = New-Object System.Windows.Forms.Label
$lblVersion.Location = New-Object System.Drawing.Point(20, 60)
$lblVersion.Size = New-Object System.Drawing.Size(400, 25)
$lblVersion.Text = "Version: 2.0 Enhanced - Windows Server User Management Tool"
$lblVersion.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$settingsPanel.Controls.Add($lblVersion)

$lblAuthor = New-Object System.Windows.Forms.Label
$lblAuthor.Location = New-Object System.Drawing.Point(20, 90)
$lblAuthor.Size = New-Object System.Drawing.Size(400, 25)
$lblAuthor.Text = "Enhanced with advanced features and optimizations"
$lblAuthor.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$settingsPanel.Controls.Add($lblAuthor)

# Event handlers
$buttonGeneratePassword.Add_Click({
    try {
        $password = Generate-RandomPassword -Length 12
        $textboxPassword.Text = $password
        $textboxResult.Clear()
        $textboxResult.AppendText("Password generated successfully.`n")
    } catch {
        $textboxResult.Clear()
        $textboxResult.AppendText("Error generating password: " + $_.Exception.Message + "`n")
    }
})

$buttonCreateUser.Add_Click({
    try {
        $username = $textboxUsername.Text.Trim()
        $password = $textboxPassword.Text
        $fullName = $textboxFullName.Text.Trim()
        $description = $textboxDescription.Text.Trim()
        $passwordNeverExpires = $chkPasswordNeverExpires.Checked
        
        # Clear previous results
        $textboxResult.Clear()
        
        # Validation
        if ([string]::IsNullOrWhiteSpace($username)) {
            $textboxResult.AppendText("ERROR: Username cannot be empty.`n")
            return
        }
        
        if ([string]::IsNullOrWhiteSpace($password)) {
            $textboxResult.AppendText("ERROR: Password cannot be empty.`n")
            return
        }
        
        if ($username.Length -lt 3) {
            $textboxResult.AppendText("ERROR: Username must be at least 3 characters long.`n")
            return
        }
        
        if ($password.Length -lt 6) {
            $textboxResult.AppendText("ERROR: Password must be at least 6 characters long.`n")
            return
        }
        
        # Create user
        $securePassword = ConvertTo-SecureString $password -AsPlainText -Force
        
        $params = @{
            Name = $username
            Password = $securePassword
            PasswordNeverExpires = $passwordNeverExpires
        }
        
        if (![string]::IsNullOrWhiteSpace($fullName)) {
            $params.FullName = $fullName
        }
        
        if (![string]::IsNullOrWhiteSpace($description)) {
            $params.Description = $description
        }
        
        New-LocalUser @params
        
        # Add user to selected groups
        $groupsAdded = @()
        $groupErrors = @()
        
        if ($chkAdministrators.Checked) {
            try {
                Add-LocalGroupMember -Group "Administrators" -Member $username
                $groupsAdded += "Administrators"
            } catch {
                $groupErrors += "Administrators: $($_.Exception.Message)"
            }
        }
        
        if ($chkRemoteDesktopUsers.Checked) {
            try {
                Add-LocalGroupMember -Group "Remote Desktop Users" -Member $username
                $groupsAdded += "Remote Desktop Users"
            } catch {
                $groupErrors += "Remote Desktop Users: $($_.Exception.Message)"
            }
        }
        
        if ($chkPowerUsers.Checked) {
            try {
                Add-LocalGroupMember -Group "Power Users" -Member $username -ErrorAction SilentlyContinue
                $groupsAdded += "Power Users"
            } catch {
                $groupErrors += "Power Users: $($_.Exception.Message)"
            }
        }
        
        $textboxResult.AppendText("SUCCESS: User created successfully!`n`n")
        $textboxResult.AppendText("User Information:`n")
        $textboxResult.AppendText("Username: $username`n")
        $textboxResult.AppendText("Password: $password`n")
        
        if (![string]::IsNullOrWhiteSpace($fullName)) {
            $textboxResult.AppendText("Full Name: $fullName`n")
        }
        
        if (![string]::IsNullOrWhiteSpace($description)) {
            $textboxResult.AppendText("Description: $description`n")
        }
        
        $textboxResult.AppendText("Password Never Expires: $($chkPasswordNeverExpires.Checked)`n")
        
        if ($groupsAdded.Count -gt 0) {
            $textboxResult.AppendText("`nGroups Added:`n")
            foreach ($group in $groupsAdded) {
                $textboxResult.AppendText("- $group`n")
            }
        }
        
        if ($groupErrors.Count -gt 0) {
            $textboxResult.AppendText("`nGroup Addition Errors:`n")
            foreach ($error in $groupErrors) {
                $textboxResult.AppendText("- $error`n")
            }
        }
        
        $textboxResult.AppendText("`nUser has been created and is ready to use.`n")
        
        # Clear form
        $textboxUsername.Clear()
        $textboxPassword.Clear()
        $textboxFullName.Clear()
        $textboxDescription.Clear()
        $chkPasswordNeverExpires.Checked = $false
        $chkAdministrators.Checked = $false
        $chkRemoteDesktopUsers.Checked = $false
        $chkPowerUsers.Checked = $false
        
    } catch {
        $textboxResult.AppendText("ERROR: Failed to create user.`n")
        $textboxResult.AppendText("Details: " + $_.Exception.Message + "`n")
        
        if ($_.Exception.Message -match "already exists") {
            $textboxResult.AppendText("`nSuggestion: Try a different username.`n")
        }
    }
})

# Additional event handlers for new features

# Group management
$btnRefreshGroups.Add_Click({
    try {
        $groupListView.Items.Clear()
        $memberListView.Items.Clear()
        
        $groups = Get-LocalGroup | Select-Object Name, Description
        
        foreach ($group in $groups) {
            $item = [System.Windows.Forms.ListViewItem]::new($group.Name)
            $item.SubItems.Add($group.Description)
            $groupListView.Items.Add($item)
        }
        
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error loading groups: " + $_.Exception.Message, "Error", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
    }
})

$groupListView.Add_SelectedIndexChanged({
    if ($groupListView.SelectedItems.Count -gt 0) {
        try {
            $selectedGroup = $groupListView.SelectedItems[0].Text
            $memberListView.Items.Clear()
            
            $members = Get-LocalGroupMember -Group $selectedGroup | Select-Object Name, ObjectClass
            
            foreach ($member in $members) {
                $item = [System.Windows.Forms.ListViewItem]::new($member.Name)
                $item.SubItems.Add($member.ObjectClass)
                $memberListView.Items.Add($item)
            }
            
        } catch {
            # Group might be empty or inaccessible
        }
    }
})

# System monitor
$btnRefreshSystem.Add_Click({
    try {
        $txtSystemInfo.Text = "Collecting system information..."
        
        # System summary format for the new interface
        $computerInfo = Get-ComputerInfo -ErrorAction SilentlyContinue
        $os = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue
        
        $info = "SISTEM OZETI`r`n"
        $info += "===================`r`n"
        $info += "Bilgisayar Adi: $env:COMPUTERNAME`r`n"
        if ($computerInfo) {
            $info += "Calisma Grubu/Domain: " + $computerInfo.CsDomain + "`r`n"
        }
        $info += "Isletim Sistemi: "
        if ($computerInfo) {
            $info += $computerInfo.WindowsProductName + "`r`n"
        } else {
            $info += "Windows Server`r`n"
        }
        $info += "Surum: " + [Environment]::OSVersion.Version + "`r`n"
        $info += "Mimari: " + [Environment]::ProcessorCount + "-bit`r`n"
        if ($os) {
            $lastBoot = $os.LastBootUpTime
            $uptime = (Get-Date) - $lastBoot
            $info += "Son Baslama: " + $lastBoot.ToString("dd.MM.yyyy HH:mm:ss") + "`r`n"
            $info += "Calisma Suresi: " + [int]$uptime.TotalDays + " gun, " + [int]$uptime.Hours + " saat, " + [int]$uptime.Minutes + " dakika`r`n"
        }
        
        $info += "`r`nKULLANICI ISTATISTIKLERI`r`n"
        $info += "========================`r`n"
        try {
            $users = Get-LocalUser | Measure-Object
            $info += "Toplam Kullanici: " + $users.Count + "`r`n"
            $enabledUsers = Get-LocalUser | Where-Object { $_.Enabled -eq $true } | Measure-Object
            $info += "Aktif Kullanici: " + $enabledUsers.Count + "`r`n"
        } catch {
            $info += "Kullanici bilgileri alinmiyor`r`n"
        }
        
        $info += "=== DISK SPACE ===`r`n"
        $drives = Get-CimInstance Win32_LogicalDisk | Where-Object { $_.DriveType -eq 3 }
        foreach ($drive in $drives) {
            $totalSize = [math]::Round($drive.Size / 1GB, 2)
            $freeSpace = [math]::Round($drive.FreeSpace / 1GB, 2)
            $usedSpace = $totalSize - $freeSpace
            $info += "Drive $($drive.DeviceID) - Total: $totalSize GB, Used: $usedSpace GB, Free: $freeSpace GB`r`n"
        }
        
        $info += "`r`n=== SERVICES STATUS ===`r`n"
        $services = @('Spooler', 'Themes', 'AudioSrv', 'BITS', 'Dhcp')
        foreach ($serviceName in $services) {
            try {
                $service = Get-Service $serviceName -ErrorAction SilentlyContinue
                if ($service) {
                    $info += "$serviceName : $($service.Status)`r`n"
                }
            } catch { }
        }
        
        $txtSystemInfo.Text = $info
        
    } catch {
        $txtSystemInfo.Text = "Error collecting system information: " + $_.Exception.Message
    }
})

# Quick action buttons event handlers
$btnUserMgmt.Add_Click({
    try {
        Start-Process "lusrmgr.msc" -ErrorAction Stop
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Kullanici yonetimi acilamadi: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
    }
})

$btnGroupMgmt.Add_Click({
    # Switch to Group Management tab
    $tabControl.SelectedIndex = 2
})

$btnEventViewer.Add_Click({
    try {
        Start-Process "eventvwr.msc" -ErrorAction Stop
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Olay goruntuleyicisi acilamadi: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
    }
})

$btnServices.Add_Click({
    try {
        Start-Process "services.msc" -ErrorAction Stop
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Hizmetler acilamadi: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
    }
})

$btnNetworkConn.Add_Click({
    try {
        Start-Process "ncpa.cpl" -ErrorAction Stop
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Ag baglantilari acilamadi: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
    }
})

$btnRegistry.Add_Click({
    $result = [System.Windows.Forms.MessageBox]::Show("Kayit defteri editoru acilacak. Bu islem sistem guvenligi icin dikkatli kullanilmalidir. Devam etmek istiyorsaniz 'Evet'i tiklayin.", "Uyari", [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning)
    if ($result -eq [System.Windows.Forms.DialogResult]::Yes) {
        try {
            Start-Process "regedit.exe" -ErrorAction Stop
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Kayit defteri editoru acilamadi: " + $_.Exception.Message, "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        }
    }
})

# Security events refresh
$btnRefreshEvents.Add_Click({
    try {
        $txtSecurityEvents.Text = "Guvenlik olaylari yukleniyor..."
        
        $securityText = "SON 24 SAATTEKi GUVENLIK OLAYLARI`r`n"
        $securityText += "======================================`r`n"
        
        $startTime = (Get-Date).AddDays(-1)
        
        try {
            # Successful logon events (Event ID 4624)
            $logonEvents = Get-WinEvent -FilterHashtable @{LogName='Security'; ID=4624; StartTime=$startTime} -MaxEvents 10 -ErrorAction SilentlyContinue
            if ($logonEvents) {
                $securityText += "BASARILI OTURUM ACMA OLAYLARI:`r`n"
                foreach ($event in $logonEvents) {
                    $time = $event.TimeCreated.ToString("dd.MM.yyyy HH:mm:ss")
                    $user = try { $event.Properties[5].Value } catch { "Bilinmiyor" }
                    $securityText += "$time | Basarili Oturum Acma | Kullanici: $user`r`n"
                }
                $securityText += "`r`n"
            }
            
            # Failed logon events (Event ID 4625) 
            $failedEvents = Get-WinEvent -FilterHashtable @{LogName='Security'; ID=4625; StartTime=$startTime} -MaxEvents 10 -ErrorAction SilentlyContinue
            if ($failedEvents) {
                $securityText += "BASARISIZ OTURUM ACMA OLAYLARI:`r`n"
                foreach ($event in $failedEvents) {
                    $time = $event.TimeCreated.ToString("dd.MM.yyyy HH:mm:ss")
                    $user = try { $event.Properties[5].Value } catch { "Bilinmiyor" }
                    $securityText += "$time | Basarisiz Oturum Acma | Kullanici: $user`r`n"
                }
                $securityText += "`r`n"
            }
            
            # User account changes (Event ID 4720)
            $userEvents = Get-WinEvent -FilterHashtable @{LogName='Security'; ID=4720; StartTime=$startTime} -MaxEvents 5 -ErrorAction SilentlyContinue
            if ($userEvents) {
                $securityText += "KULLANICI HESABI DEGISIKLIKLERI:`r`n"
                foreach ($event in $userEvents) {
                    $time = $event.TimeCreated.ToString("dd.MM.yyyy HH:mm:ss")
                    $user = try { $event.Properties[0].Value } catch { "Bilinmiyor" }
                    $securityText += "$time | Kullanici Olusturuldu | Kullanici: $user`r`n"
                }
                $securityText += "`r`n"
            }
            
        } catch {
            $securityText += "Guvenlik olaylarina erisim hatasi: " + $_.Exception.Message + "`r`n"
        }
        
        if ($securityText.Length -lt 200) {
            $securityText += "Son 24 saatte onemli guvenlik olayi bulunamadi.`r`n"
        }
        
        $securityText += "`r`nSon Guncelleme: " + (Get-Date).ToString("dd.MM.yyyy HH:mm:ss")
        
        $txtSecurityEvents.Text = $securityText
        
    } catch {
        $txtSecurityEvents.Text = "Guvenlik olaylari yuklenirken hata olustu: " + $_.Exception.Message
    }
})

# CSV operations
$btnBrowseCsv.Add_Click({
    $openFileDialog = New-Object System.Windows.Forms.OpenFileDialog
    $openFileDialog.Filter = "CSV files (*.csv)|*.csv|All files (*.*)|*.*"
    $openFileDialog.Title = "Select CSV File"
    
    if ($openFileDialog.ShowDialog() -eq 'OK') {
        $txtCsvPath.Text = $openFileDialog.FileName
    }
})

$btnImportCsv.Add_Click({
    try {
        if ([string]::IsNullOrWhiteSpace($txtCsvPath.Text)) {
            [System.Windows.Forms.MessageBox]::Show("Please select a CSV file!", "Error", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning)
            return
        }
        
        if (-not (Test-Path $txtCsvPath.Text)) {
            [System.Windows.Forms.MessageBox]::Show("CSV file not found!", "Error", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
            return
        }
        
        $txtBulkResults.Text = "Importing users from CSV...`r`n"
        
        $csvData = Import-Csv $txtCsvPath.Text
        $successCount = 0
        $failCount = 0
        $results = ""
        
        foreach ($row in $csvData) {
            try {
                $username = $row.Username
                $password = $row.Password
                $fullName = $row.FullName
                $description = $row.Description
                
                if ([string]::IsNullOrWhiteSpace($password)) {
                    $password = Generate-RandomPassword -Length 12
                }
                
                $securePassword = ConvertTo-SecureString $password -AsPlainText -Force
                
                $params = @{
                    Name = $username
                    Password = $securePassword
                }
                
                if ($fullName) { $params.FullName = $fullName }
                if ($description) { $params.Description = $description }
                
                New-LocalUser @params
                
                $results += "SUCCESS: User '$username' created`r`n"
                $successCount++
                
            } catch {
                $results += "ERROR: Failed to create user '$($row.Username)' - $($_.Exception.Message)`r`n"
                $failCount++
            }
        }
        
        $results += "`r`n=== IMPORT SUMMARY ===`r`n"
        $results += "Total Processed: $($csvData.Count)`r`n"
        $results += "Successful: $successCount`r`n"
        $results += "Failed: $failCount`r`n"
        
        $txtBulkResults.Text = $results
        
        [System.Windows.Forms.MessageBox]::Show("CSV import completed!`nSuccessful: $successCount`nFailed: $failCount", "Import Complete", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
        
    } catch {
        $txtBulkResults.Text = "CSV import failed: " + $_.Exception.Message
        [System.Windows.Forms.MessageBox]::Show("CSV import error: " + $_.Exception.Message, "Error", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
    }
})

# Initial load for new tabs
try {
    $btnRefreshGroups.PerformClick()
    $btnRefreshSystem.PerformClick()
    $btnRefreshEvents.PerformClick()
} catch { }

# USER EDIT DIALOG FUNCTION
function Show-UserEditDialog {
    param([string]$username)
    
    # Get user information
    try {
        $user = Get-LocalUser -Name $username
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Kullanici bilgileri alinamadi: $($_.Exception.Message)", "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        return $false
    }
    
    # Create edit form
    $editForm = New-Object System.Windows.Forms.Form
    $editForm.Text = "Kullanici Duzenle - $username"
    $editForm.Size = New-Object System.Drawing.Size(500, 520)
    $editForm.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterParent
    $editForm.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::FixedDialog
    $editForm.MaximizeBox = $false
    $editForm.MinimizeBox = $false
    $editForm.BackColor = $backgroundColor
    
    # Main panel
    $editMainPanel = New-Object System.Windows.Forms.Panel
    $editMainPanel.Location = New-Object System.Drawing.Point(20, 20)
    $editMainPanel.Size = New-Object System.Drawing.Size(440, 430)
    $editMainPanel.BackColor = $cardColor
    $editMainPanel.BorderStyle = "None"
    $editForm.Controls.Add($editMainPanel)
    
    # Title
    $editTitle = New-Object System.Windows.Forms.Label
    $editTitle.Location = New-Object System.Drawing.Point(20, 15)
    $editTitle.Size = New-Object System.Drawing.Size(400, 30)
    $editTitle.Text = "Kullanici Bilgilerini Duzenle"
    $editTitle.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
    $editTitle.ForeColor = $textColor
    $editMainPanel.Controls.Add($editTitle)
    
    # Username label (read-only)
    $lblEditUsername = New-Object System.Windows.Forms.Label
    $lblEditUsername.Location = New-Object System.Drawing.Point(20, 60)
    $lblEditUsername.Size = New-Object System.Drawing.Size(120, 20)
    $lblEditUsername.Text = "Kullanici Adi:"
    $lblEditUsername.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    $lblEditUsername.ForeColor = $textColor
    $editMainPanel.Controls.Add($lblEditUsername)
    
    $txtEditUsername = New-Object System.Windows.Forms.TextBox
    $txtEditUsername.Location = New-Object System.Drawing.Point(150, 57)
    $txtEditUsername.Size = New-Object System.Drawing.Size(250, 25)
    $txtEditUsername.Text = $user.Name
    $txtEditUsername.ReadOnly = $true
    $txtEditUsername.BackColor = [System.Drawing.Color]::LightGray
    $txtEditUsername.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    $editMainPanel.Controls.Add($txtEditUsername)
    
    # Full Name
    $lblEditFullName = New-Object System.Windows.Forms.Label
    $lblEditFullName.Location = New-Object System.Drawing.Point(20, 100)
    $lblEditFullName.Size = New-Object System.Drawing.Size(120, 20)
    $lblEditFullName.Text = "Tam Ad:"
    $lblEditFullName.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    $lblEditFullName.ForeColor = $textColor
    $editMainPanel.Controls.Add($lblEditFullName)
    
    $txtEditFullName = New-Object System.Windows.Forms.TextBox
    $txtEditFullName.Location = New-Object System.Drawing.Point(150, 97)
    $txtEditFullName.Size = New-Object System.Drawing.Size(250, 25)
    $txtEditFullName.Text = if ($user.FullName) { $user.FullName } else { "" }
    $txtEditFullName.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    $editMainPanel.Controls.Add($txtEditFullName)
    
    # Description
    $lblEditDescription = New-Object System.Windows.Forms.Label
    $lblEditDescription.Location = New-Object System.Drawing.Point(20, 140)
    $lblEditDescription.Size = New-Object System.Drawing.Size(120, 20)
    $lblEditDescription.Text = "Aciklama:"
    $lblEditDescription.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    $lblEditDescription.ForeColor = $textColor
    $editMainPanel.Controls.Add($lblEditDescription)
    
    $txtEditDescription = New-Object System.Windows.Forms.TextBox
    $txtEditDescription.Location = New-Object System.Drawing.Point(150, 137)
    $txtEditDescription.Size = New-Object System.Drawing.Size(250, 25)
    $txtEditDescription.Text = if ($user.Description) { $user.Description } else { "" }
    $txtEditDescription.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    $editMainPanel.Controls.Add($txtEditDescription)
    
    # Account Status
    $lblEditStatus = New-Object System.Windows.Forms.Label
    $lblEditStatus.Location = New-Object System.Drawing.Point(20, 180)
    $lblEditStatus.Size = New-Object System.Drawing.Size(120, 20)
    $lblEditStatus.Text = "Hesap Durumu:"
    $lblEditStatus.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    $lblEditStatus.ForeColor = $textColor
    $editMainPanel.Controls.Add($lblEditStatus)
    
    $chkEditEnabled = New-Object System.Windows.Forms.CheckBox
    $chkEditEnabled.Location = New-Object System.Drawing.Point(150, 177)
    $chkEditEnabled.Size = New-Object System.Drawing.Size(200, 25)
    $chkEditEnabled.Text = "Hesap aktif"
    $chkEditEnabled.Checked = $user.Enabled
    $chkEditEnabled.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    $chkEditEnabled.ForeColor = $textColor
    $editMainPanel.Controls.Add($chkEditEnabled)
    
    # Password options
    $lblEditPassword = New-Object System.Windows.Forms.Label
    $lblEditPassword.Location = New-Object System.Drawing.Point(20, 220)
    $lblEditPassword.Size = New-Object System.Drawing.Size(120, 20)
    $lblEditPassword.Text = "Sifre Secenekleri:"
    $lblEditPassword.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    $lblEditPassword.ForeColor = $textColor
    $editMainPanel.Controls.Add($lblEditPassword)
    
    $chkEditPasswordNeverExpires = New-Object System.Windows.Forms.CheckBox
    $chkEditPasswordNeverExpires.Location = New-Object System.Drawing.Point(150, 217)
    $chkEditPasswordNeverExpires.Size = New-Object System.Drawing.Size(200, 25)
    $chkEditPasswordNeverExpires.Text = "Sifre asla sona ermesin"
    $chkEditPasswordNeverExpires.Checked = $user.PasswordNeverExpires
    $chkEditPasswordNeverExpires.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    $chkEditPasswordNeverExpires.ForeColor = $textColor
    $editMainPanel.Controls.Add($chkEditPasswordNeverExpires)
    
    # Group memberships
    $lblEditGroups = New-Object System.Windows.Forms.Label
    $lblEditGroups.Location = New-Object System.Drawing.Point(20, 250)
    $lblEditGroups.Size = New-Object System.Drawing.Size(120, 20)
    $lblEditGroups.Text = "Grup Uyelikleri:"
    $lblEditGroups.Font = New-Object System.Drawing.Font("Segoe UI", 10)
    $lblEditGroups.ForeColor = $textColor
    $editMainPanel.Controls.Add($lblEditGroups)
    
    # Get user's current groups
    $userGroups = @()
    try {
        $userGroups = Get-LocalGroup | Where-Object { (Get-LocalGroupMember -Group $_.Name -ErrorAction SilentlyContinue | Where-Object { $_.Name -eq $username }) }
    } catch { }
    
    $chkEditAdministrators = New-Object System.Windows.Forms.CheckBox
    $chkEditAdministrators.Location = New-Object System.Drawing.Point(150, 247)
    $chkEditAdministrators.Size = New-Object System.Drawing.Size(120, 20)
    $chkEditAdministrators.Text = "Administrators"
    $chkEditAdministrators.Font = New-Object System.Drawing.Font("Segoe UI", 9)
    $chkEditAdministrators.ForeColor = $textColor
    $chkEditAdministrators.Checked = ($userGroups | Where-Object { $_.Name -eq "Administrators" }) -ne $null
    $editMainPanel.Controls.Add($chkEditAdministrators)
    
    $chkEditRemoteDesktopUsers = New-Object System.Windows.Forms.CheckBox
    $chkEditRemoteDesktopUsers.Location = New-Object System.Drawing.Point(280, 247)
    $chkEditRemoteDesktopUsers.Size = New-Object System.Drawing.Size(140, 20)
    $chkEditRemoteDesktopUsers.Text = "Remote Desktop Users"
    $chkEditRemoteDesktopUsers.Font = New-Object System.Drawing.Font("Segoe UI", 9)
    $chkEditRemoteDesktopUsers.ForeColor = $textColor
    $chkEditRemoteDesktopUsers.Checked = ($userGroups | Where-Object { $_.Name -eq "Remote Desktop Users" }) -ne $null
    $editMainPanel.Controls.Add($chkEditRemoteDesktopUsers)
    
    $chkEditPowerUsers = New-Object System.Windows.Forms.CheckBox
    $chkEditPowerUsers.Location = New-Object System.Drawing.Point(150, 270)
    $chkEditPowerUsers.Size = New-Object System.Drawing.Size(120, 20)
    $chkEditPowerUsers.Text = "Power Users"
    $chkEditPowerUsers.Font = New-Object System.Drawing.Font("Segoe UI", 9)
    $chkEditPowerUsers.ForeColor = $textColor
    $chkEditPowerUsers.Checked = ($userGroups | Where-Object { $_.Name -eq "Power Users" }) -ne $null
    $editMainPanel.Controls.Add($chkEditPowerUsers)

    # New password section
    $btnEditChangePassword = New-Object System.Windows.Forms.Button
    $btnEditChangePassword.Location = New-Object System.Drawing.Point(280, 270)
    $btnEditChangePassword.Size = New-Object System.Drawing.Size(120, 25)
    $btnEditChangePassword.Text = "Yeni Sifre Olustur"
    $btnEditChangePassword.BackColor = $warningColor
    $btnEditChangePassword.ForeColor = [System.Drawing.Color]::White
    $btnEditChangePassword.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $btnEditChangePassword.Font = New-Object System.Drawing.Font("Segoe UI", 8)
    $editMainPanel.Controls.Add($btnEditChangePassword)
    
    # New password display (moved below)
    $txtEditNewPassword = New-Object System.Windows.Forms.TextBox
    $txtEditNewPassword.Location = New-Object System.Drawing.Point(150, 300)
    $txtEditNewPassword.Size = New-Object System.Drawing.Size(250, 25)
    $txtEditNewPassword.ReadOnly = $true
    $txtEditNewPassword.BackColor = [System.Drawing.Color]::LightYellow
    $txtEditNewPassword.Font = New-Object System.Drawing.Font("Consolas", 9)
    $txtEditNewPassword.Visible = $false
    $txtEditNewPassword.TextAlign = [System.Windows.Forms.HorizontalAlignment]::Center
    $editMainPanel.Controls.Add($txtEditNewPassword)
    
    # Action buttons
    $btnEditSave = New-Object System.Windows.Forms.Button
    $btnEditSave.Location = New-Object System.Drawing.Point(250, 370)
    $btnEditSave.Size = New-Object System.Drawing.Size(80, 35)
    $btnEditSave.Text = "Kaydet"
    $btnEditSave.BackColor = $successColor
    $btnEditSave.ForeColor = [System.Drawing.Color]::White
    $btnEditSave.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $btnEditSave.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    $editMainPanel.Controls.Add($btnEditSave)
    
    $btnEditCancel = New-Object System.Windows.Forms.Button
    $btnEditCancel.Location = New-Object System.Drawing.Point(340, 370)
    $btnEditCancel.Size = New-Object System.Drawing.Size(80, 35)
    $btnEditCancel.Text = "Iptal"
    $btnEditCancel.BackColor = [System.Drawing.Color]::FromArgb(149, 165, 166)
    $btnEditCancel.ForeColor = [System.Drawing.Color]::White
    $btnEditCancel.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $btnEditCancel.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    $editMainPanel.Controls.Add($btnEditCancel)
    
    # Variables for dialog result
    $newPassword = $null
    $dialogResult = $false
    
    # Change Password button event
    $btnEditChangePassword.Add_Click({
        $newPassword = Generate-RandomPassword -Length 12
        $txtEditNewPassword.Text = $newPassword
        $txtEditNewPassword.Visible = $true
        $btnEditChangePassword.Text = "Sifre Yenilendi"
        $btnEditChangePassword.BackColor = $successColor
    })
    
    # Save button event
    $btnEditSave.Add_Click({
        try {
            # Update user properties
            $updateParams = @{
                Name = $username
            }
            
            if ($txtEditFullName.Text.Trim() -ne "") {
                $updateParams.FullName = $txtEditFullName.Text.Trim()
            }
            
            if ($txtEditDescription.Text.Trim() -ne "") {
                $updateParams.Description = $txtEditDescription.Text.Trim()
            }
            
            $updateParams.PasswordNeverExpires = $chkEditPasswordNeverExpires.Checked
            
            # Update password if changed
            if ($newPassword) {
                $securePassword = ConvertTo-SecureString $newPassword -AsPlainText -Force
                $updateParams.Password = $securePassword
            }
            
            # Apply updates
            Set-LocalUser @updateParams
            
            # Enable/Disable user if status changed
            if ($chkEditEnabled.Checked -ne $user.Enabled) {
                if ($chkEditEnabled.Checked) {
                    Enable-LocalUser -Name $username
                } else {
                    Disable-LocalUser -Name $username
                }
            }
            
            # Handle group memberships
            $groupsAdded = @()
            $groupsRemoved = @()
            $groupErrors = @()
            
            # Administrators group
            $wasInAdmins = ($userGroups | Where-Object { $_.Name -eq "Administrators" }) -ne $null
            if ($chkEditAdministrators.Checked -and -not $wasInAdmins) {
                try {
                    Add-LocalGroupMember -Group "Administrators" -Member $username -ErrorAction Stop
                    $groupsAdded += "Administrators"
                } catch {
                    $groupErrors += "Administrators ekleme hatasi: $($_.Exception.Message)"
                }
            }
            elseif (-not $chkEditAdministrators.Checked -and $wasInAdmins) {
                try {
                    Remove-LocalGroupMember -Group "Administrators" -Member $username -ErrorAction Stop
                    $groupsRemoved += "Administrators"
                } catch {
                    $groupErrors += "Administrators cikarma hatasi: $($_.Exception.Message)"
                }
            }
            
            # Remote Desktop Users group
            $wasInRDU = ($userGroups | Where-Object { $_.Name -eq "Remote Desktop Users" }) -ne $null
            if ($chkEditRemoteDesktopUsers.Checked -and -not $wasInRDU) {
                try {
                    Add-LocalGroupMember -Group "Remote Desktop Users" -Member $username -ErrorAction Stop
                    $groupsAdded += "Remote Desktop Users"
                } catch {
                    $groupErrors += "Remote Desktop Users ekleme hatasi: $($_.Exception.Message)"
                }
            }
            elseif (-not $chkEditRemoteDesktopUsers.Checked -and $wasInRDU) {
                try {
                    Remove-LocalGroupMember -Group "Remote Desktop Users" -Member $username -ErrorAction Stop
                    $groupsRemoved += "Remote Desktop Users"
                } catch {
                    $groupErrors += "Remote Desktop Users cikarma hatasi: $($_.Exception.Message)"
                }
            }
            
            # Power Users group
            $wasInPowerUsers = ($userGroups | Where-Object { $_.Name -eq "Power Users" }) -ne $null
            if ($chkEditPowerUsers.Checked -and -not $wasInPowerUsers) {
                try {
                    Add-LocalGroupMember -Group "Power Users" -Member $username -ErrorAction Stop
                    $groupsAdded += "Power Users"
                } catch {
                    $groupErrors += "Power Users ekleme hatasi: $($_.Exception.Message)"
                }
            }
            elseif (-not $chkEditPowerUsers.Checked -and $wasInPowerUsers) {
                try {
                    Remove-LocalGroupMember -Group "Power Users" -Member $username -ErrorAction Stop
                    $groupsRemoved += "Power Users"
                } catch {
                    $groupErrors += "Power Users cikarma hatasi: $($_.Exception.Message)"
                }
            }
            
            $dialogResult = $true
            $editForm.Close()
            
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Kullanici guncelleme hatasi: $($_.Exception.Message)", "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        }
    })
    
    # Cancel button event
    $btnEditCancel.Add_Click({
        $editForm.Close()
    })
    
    # Show dialog and return result
    $editForm.ShowDialog() | Out-Null
    return @{
        Success = $dialogResult
        NewPassword = $newPassword
        GroupsAdded = $groupsAdded
        GroupsRemoved = $groupsRemoved
        GroupErrors = $groupErrors
    }
}

# USER MANAGEMENT EVENT HANDLERS

# Function to load user data into DataGridView
function Load-UserData {
    try {
        $dataGridUsers.Rows.Clear()
        
        $users = Get-LocalUser | Where-Object { $_.Name -ne "DefaultAccount" -and $_.Name -ne "WDAGUtilityAccount" }
        
        foreach ($user in $users) {
            # Get last logon time
            $lastLogon = "Bilinmiyor"
            try {
                $logonInfo = Get-WinEvent -FilterHashtable @{LogName='Security'; ID=4624} -MaxEvents 1 | Where-Object { $_.Properties[5].Value -eq $user.Name }
                if ($logonInfo) {
                    $lastLogon = $logonInfo.TimeCreated.ToString("dd.MM.yyyy HH:mm")
                }
            }
            catch {
                $lastLogon = "Veri yok"
            }
            
            # Calculate password age
            $passwordAge = "Bilinmiyor"
            try {
                if ($user.PasswordLastSet) {
                    $passwordAge = ((Get-Date) - $user.PasswordLastSet).Days.ToString() + " gun"
                }
            }
            catch {
                $passwordAge = "Hesaplanamadi"
            }
            
            # Status
            $status = if ($user.Enabled) { "Aktif" } else { "Pasif" }
            
            # Add row to DataGridView
            $row = $dataGridUsers.Rows.Add()
            $dataGridUsers.Rows[$row].Cells[0].Value = $user.Name
            $dataGridUsers.Rows[$row].Cells[1].Value = if ($user.FullName) { $user.FullName } else { "System Account" }
            $dataGridUsers.Rows[$row].Cells[2].Value = if ($user.Description) { $user.Description } else { "Aciklama yok" }
            $dataGridUsers.Rows[$row].Cells[3].Value = $status
            $dataGridUsers.Rows[$row].Cells[4].Value = $lastLogon
            $dataGridUsers.Rows[$row].Cells[5].Value = $passwordAge
            
            # Color coding for status
            if ($user.Enabled) {
                $dataGridUsers.Rows[$row].Cells[3].Style.BackColor = [System.Drawing.Color]::LightGreen
            } else {
                $dataGridUsers.Rows[$row].Cells[3].Style.BackColor = [System.Drawing.Color]::LightCoral
            }
        }
        
        # Update title with user count
        $userCount = $users.Count
        $lblUserManagement.Text = "Sistem Kullanicilari ($userCount kullanici)"
        
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Kullanici verileri yuklenirken hata olustu: $($_.Exception.Message)", "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
    }
}

# Refresh Users button event
$btnRefreshUsers.Add_Click({
    Load-UserData
})

# Delete User button event
$btnDeleteUser.Add_Click({
    if ($dataGridUsers.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show("Lutfen silinecek kullaniciyi secin.", "Uyari", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning)
        return
    }
    
    $selectedUsername = $dataGridUsers.SelectedRows[0].Cells[0].Value
    
    # Confirmation dialog
    $result = [System.Windows.Forms.MessageBox]::Show("'$selectedUsername' kullanicisini silmek istediginizden emin misiniz?`n`nBu islem geri alinamaz!", "Kullanici Silme Onayı", [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
    
    if ($result -eq [System.Windows.Forms.DialogResult]::Yes) {
        try {
            Remove-LocalUser -Name $selectedUsername
            [System.Windows.Forms.MessageBox]::Show("Kullanici '$selectedUsername' basariyla silindi.", "Basarili", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
            Load-UserData  # Refresh the list
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Kullanici silinirken hata olustu: $($_.Exception.Message)", "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        }
    }
})

# Edit User button event
$btnEditUser.Add_Click({
    if ($dataGridUsers.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show("Lutfen duzenlenecek kullaniciyi secin.", "Uyari", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning)
        return
    }
    
    $selectedUsername = $dataGridUsers.SelectedRows[0].Cells[0].Value
    
    # Show edit dialog
    $editResult = Show-UserEditDialog -username $selectedUsername
    
    if ($editResult.Success) {
        # Build success message
        $message = "Kullanici '$selectedUsername' basariyla guncellendi."
        
        if ($editResult.NewPassword) {
            $message += "`n`nYeni sifre olusturuldu: $($editResult.NewPassword)`n`nLutfen bu sifreyi guvende saklayın!"
        }
        
        if ($editResult.GroupsAdded -and $editResult.GroupsAdded.Count -gt 0) {
            $message += "`n`nEklenen gruplar: " + ($editResult.GroupsAdded -join ", ")
        }
        
        if ($editResult.GroupsRemoved -and $editResult.GroupsRemoved.Count -gt 0) {
            $message += "`n`nCikarilan gruplar: " + ($editResult.GroupsRemoved -join ", ")
        }
        
        if ($editResult.GroupErrors -and $editResult.GroupErrors.Count -gt 0) {
            $message += "`n`nGrup islem hatalari:`n" + ($editResult.GroupErrors -join "`n")
        }
        
        [System.Windows.Forms.MessageBox]::Show($message, "Basarili", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
        
        # Refresh user list
        Load-UserData
    }
})

# Reset Password button event
$btnResetPassword.Add_Click({
    if ($dataGridUsers.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show("Lutfen sifresi sifirlanacak kullaniciyi secin.", "Uyari", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning)
        return
    }
    
    $selectedUsername = $dataGridUsers.SelectedRows[0].Cells[0].Value
    
    # Generate new password
    $newPassword = Generate-RandomPassword -Length 12
    
    # Confirmation dialog
    $result = [System.Windows.Forms.MessageBox]::Show("'$selectedUsername' kullanicisinin sifresini sifirlamak istediginizden emin misiniz?`n`nYeni sifre otomatik olusturulacaktir.", "Sifre Sifirlama Onayi", [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
    
    if ($result -eq [System.Windows.Forms.DialogResult]::Yes) {
        try {
            $securePassword = ConvertTo-SecureString $newPassword -AsPlainText -Force
            Set-LocalUser -Name $selectedUsername -Password $securePassword
            
            # Show new password to admin
            [System.Windows.Forms.MessageBox]::Show("Kullanici '$selectedUsername' sifresi basariyla sifirlandi.`n`nYeni Sifre: $newPassword`n`nLutfen bu sifreyi guvende saklayın!", "Sifre Sifirlandi", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
            Load-UserData  # Refresh the list
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Sifre sifirlanirken hata olustu: $($_.Exception.Message)", "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        }
    }
})

# Change Status button event
$btnChangeStatus.Add_Click({
    if ($dataGridUsers.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show("Lutfen durumu degistirilecek kullaniciyi secin.", "Uyari", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning)
        return
    }
    
    $selectedUsername = $dataGridUsers.SelectedRows[0].Cells[0].Value
    $currentStatus = $dataGridUsers.SelectedRows[0].Cells[3].Value
    
    $newStatus = if ($currentStatus -eq "Aktif") { "Pasif" } else { "Aktif" }
    $action = if ($currentStatus -eq "Aktif") { "devre disi birak" } else { "aktif hale getir" }
    
    # Confirmation dialog
    $result = [System.Windows.Forms.MessageBox]::Show("'$selectedUsername' kullanicisini $action istediginizden emin misiniz?", "Durum Degistirme Onayi", [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
    
    if ($result -eq [System.Windows.Forms.DialogResult]::Yes) {
        try {
            if ($currentStatus -eq "Aktif") {
                Disable-LocalUser -Name $selectedUsername
            } else {
                Enable-LocalUser -Name $selectedUsername
            }
            
            [System.Windows.Forms.MessageBox]::Show("Kullanici '$selectedUsername' durumu '$newStatus' olarak degistirildi.", "Basarili", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
            Load-UserData  # Refresh the list
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Kullanici durumu degistirilirken hata olustu: $($_.Exception.Message)", "Hata", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
        }
    }
})

# Load initial user data when form loads
Load-UserData

# Show form
$form.ShowDialog() | Out-Null
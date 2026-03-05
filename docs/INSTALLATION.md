# maxregnerOS Installation Guide

Complete guide for installing maxregnerOS on your Samsung device.

## 📋 Prerequisites

### System Requirements
- **Host OS**: Linux (Ubuntu 20.04+ recommended) or Windows with WSL2
- **RAM**: Minimum 8GB, recommended 16GB+
- **Storage**: 100GB+ free space
- **Internet**: Stable connection for firmware downloads

### Required Tools
- **ADB & Fastboot**: Latest Android platform tools
- **Heimdall**: For Samsung device flashing (Linux/Windows)
- **Odin**: Alternative flashing tool (Windows only)
- **Java**: OpenJDK 11 or higher
- **Python**: Version 3.8+

### Device Requirements
- **Samsung Device**: Any device supported by Elite-UI-Astro
- **Bootloader**: Unlocked bootloader (if required)
- **Recovery**: Custom recovery (TWRP recommended)
- **Backup**: Complete device backup before proceeding

## 🔧 Build Environment Setup

### 1. Clone maxregnerOS Repository
```bash
git clone https://github.com/regnermax36-glitch/Elite-UI-Astro.git maxregnerOS
cd maxregnerOS
git checkout ui-8.0  # or latest branch
```

### 2. Install Dependencies
```bash
# Ubuntu/Debian
sudo apt update
sudo apt install -y git wget curl unzip zip p7zip-full \
    openjdk-11-jdk python3 python3-pip nodejs npm \
    build-essential libc6-dev-i386 lib32z1

# Install additional tools
pip3 install requests beautifulsoup4 lxml
```

### 3. Setup Build Environment
```bash
# Make build script executable
chmod +x build.sh

# Install prebuilt tools
sudo chmod +x -R prebuilts/
```

## 📱 Device Preparation

### 1. Enable Developer Options
1. Go to **Settings** → **About phone**
2. Tap **Build number** 7 times
3. Go back to **Settings** → **Developer options**
4. Enable **USB debugging**
5. Enable **OEM unlocking** (if available)

### 2. Unlock Bootloader (if required)
⚠️ **Warning**: This will void your warranty and erase all data!

```bash
# Boot to download mode
adb reboot download

# Unlock bootloader (device-specific commands)
# Follow your device's specific unlock procedure
```

### 3. Install Custom Recovery
```bash
# Download TWRP for your device
# Flash using Heimdall or Odin
heimdall flash --RECOVERY twrp-device.img --no-reboot
```

### 4. Create Complete Backup
```bash
# Boot to recovery mode
adb reboot recovery

# In TWRP, create NANDroid backup of:
# - Boot
# - System
# - Data
# - Recovery
# - EFS (important!)
```

## 🏗️ Building maxregnerOS

### 1. Configure Build
```bash
# Run as root (required for build process)
sudo su

# Start build process
./build.sh --build
```

### 2. Select Device
The build system will show available devices:
```
Available objectives:
1) SM-G998B (Galaxy S21 Ultra)
2) SM-G991B (Galaxy S21)
3) SM-N986B (Galaxy Note20 Ultra)
...
Select device [1-X]:
```

### 3. Build Process
The build system will automatically:
1. **Download Firmware**: Latest Samsung firmware for your device
2. **Extract Files**: Unpack firmware components
3. **Apply Patches**: Elite-UI-Astro base patches
4. **Apply maxregnerOS**: UI, animations, and exclusive features
5. **Create Flashable ZIP**: Ready-to-flash ROM package

### 4. Build Output
Completed build will be in:
```
out/
├── maxregnerOS-[device]-[version].zip
├── firmware/
│   ├── AP_[firmware].tar.md5
│   ├── BL_[firmware].tar.md5
│   ├── CP_[firmware].tar.md5
│   └── CSC_[firmware].tar.md5
└── logs/
    └── build.log
```

## 📲 Installation Methods

### Method 1: Custom Recovery (Recommended)
1. **Boot to Recovery**:
   ```bash
   adb reboot recovery
   ```

2. **Wipe System** (in TWRP):
   - Wipe → Advanced Wipe
   - Select: System, Data, Cache, Dalvik
   - Swipe to wipe

3. **Install maxregnerOS**:
   - Install → Select maxregnerOS ZIP
   - Swipe to confirm flash
   - Wait for completion

4. **Reboot System**:
   - Reboot → System
   - First boot may take 10-15 minutes

### Method 2: Odin/Heimdall (Advanced)
⚠️ **Advanced users only**

1. **Boot to Download Mode**:
   ```bash
   adb reboot download
   ```

2. **Flash with Odin** (Windows):
   - Load AP, BL, CP, CSC files
   - Click Start
   - Wait for completion

3. **Flash with Heimdall** (Linux):
   ```bash
   heimdall flash --AP AP_file.tar.md5 --BL BL_file.tar.md5 \
                  --CP CP_file.tar.md5 --CSC CSC_file.tar.md5
   ```

## ⚙️ Post-Installation Setup

### 1. First Boot
- **Initial Setup**: Complete Android setup wizard
- **maxregnerOS Welcome**: Configure maxregnerOS features
- **Google Services**: Sign in to Google account
- **Samsung Account**: Optional Samsung services

### 2. maxregnerOS Configuration
1. **Open maxregnerOS Settings**
2. **Configure Themes**: Select preferred theme
3. **Animation Settings**: Adjust animation preferences
4. **Privacy Shield**: Configure privacy settings
5. **Performance Mode**: Select performance profile

### 3. Restore Data
- **Google Backup**: Restore from Google backup
- **Samsung Smart Switch**: Transfer from old device
- **Manual Restore**: Restore individual app data

## 🔧 Troubleshooting

### Common Issues

#### Build Fails
```bash
# Check build log
cat out/logs/build.log

# Common fixes:
sudo chmod +x -R prebuilts/
sudo apt install missing-package
```

#### Boot Loop
1. Boot to recovery
2. Wipe cache/dalvik
3. If persistent, restore backup

#### Missing Features
1. Check device compatibility
2. Verify complete installation
3. Clear system cache

#### Performance Issues
1. Check animation settings
2. Disable unnecessary features
3. Perform factory reset

### Getting Help
- **GitHub Issues**: Report bugs and issues
- **Community Forums**: Get help from other users
- **Documentation**: Check comprehensive guides
- **Logs**: Always include relevant log files

## 🔄 Updates

### OTA Updates
maxregnerOS supports over-the-air updates:
1. **Settings** → **System** → **System update**
2. **Check for updates**
3. **Download and install**

### Manual Updates
1. Download latest maxregnerOS build
2. Boot to recovery
3. Install update ZIP (no wipe needed)
4. Reboot system

## 🔙 Reverting to Stock

### Complete Stock Restore
1. **Download Stock Firmware**: From Samsung or SamMobile
2. **Boot to Download Mode**
3. **Flash Stock Firmware**: Using Odin/Heimdall
4. **Factory Reset**: In recovery mode

### Backup Restore
1. **Boot to Recovery**
2. **Restore NANDroid Backup**
3. **Reboot System**

## ⚠️ Important Notes

### Warranty
- Installing custom ROM voids warranty
- Some features may trigger Knox
- Proceed at your own risk

### Safety
- Always backup before flashing
- Ensure stable power during flash
- Use correct firmware for your device
- Never interrupt flashing process

### Support
- maxregnerOS is community-supported
- No official Samsung support
- Use at your own discretion

---

*Enjoy your maxregnerOS experience! 🚀*

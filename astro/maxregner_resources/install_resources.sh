#!/bin/bash
#
# maxregnerOS Resource Manager
# Installs wallpapers, fonts, themes, and other visual resources
#

RESOURCES_DIR="$ASTROROM/astro/maxregner_resources"
SYSTEM_DIR="$WORKDIR/system"

echo "🎨 Installing maxregnerOS resources..."

# Install wallpapers
echo "🖼️ Installing maxregnerOS wallpapers..."
if [[ -d "$RESOURCES_DIR/wallpapers" ]]; then
    mkdir -p "$SYSTEM_DIR/media/wallpapers/maxregner"
    cp -r "$RESOURCES_DIR/wallpapers/"* "$SYSTEM_DIR/media/wallpapers/maxregner/"
    
    # Create wallpaper metadata
    cat > "$SYSTEM_DIR/media/wallpapers/maxregner/wallpapers.xml" << EOF
<?xml version="1.0" encoding="utf-8"?>
<wallpapers>
    <wallpaper src="maxregner_01.jpg" name="maxregnerOS Aurora" author="regnermax36" />
    <wallpaper src="maxregner_02.jpg" name="maxregnerOS Gradient" author="regnermax36" />
    <wallpaper src="maxregner_03.jpg" name="maxregnerOS Abstract" author="regnermax36" />
    <wallpaper src="maxregner_04.jpg" name="maxregnerOS Minimal" author="regnermax36" />
    <wallpaper src="maxregner_05.jpg" name="maxregnerOS Dark" author="regnermax36" />
</wallpapers>
EOF
    echo "✅ Wallpapers installed"
fi

# Install fonts
echo "🔤 Installing maxregnerOS fonts..."
if [[ -d "$RESOURCES_DIR/fonts" ]]; then
    mkdir -p "$SYSTEM_DIR/fonts/maxregner"
    cp -r "$RESOURCES_DIR/fonts/"* "$SYSTEM_DIR/fonts/maxregner/"
    
    # Create font configuration
    cat > "$SYSTEM_DIR/etc/fonts_maxregner.xml" << EOF
<?xml version="1.0" encoding="utf-8"?>
<familyset>
    <family name="maxregner-sans">
        <font weight="300" style="normal">MaxregnerSans-Light.ttf</font>
        <font weight="400" style="normal">MaxregnerSans-Regular.ttf</font>
        <font weight="500" style="normal">MaxregnerSans-Medium.ttf</font>
        <font weight="700" style="normal">MaxregnerSans-Bold.ttf</font>
    </family>
    <family name="maxregner-serif">
        <font weight="400" style="normal">MaxregnerSerif-Regular.ttf</font>
        <font weight="700" style="normal">MaxregnerSerif-Bold.ttf</font>
    </family>
    <family name="maxregner-mono">
        <font weight="400" style="normal">MaxregnerMono-Regular.ttf</font>
    </family>
</familyset>
EOF
    echo "✅ Fonts installed"
fi

# Install themes
echo "🎨 Installing maxregnerOS themes..."
if [[ -d "$RESOURCES_DIR/themes" ]]; then
    mkdir -p "$SYSTEM_DIR/media/themes/maxregner"
    cp -r "$RESOURCES_DIR/themes/"* "$SYSTEM_DIR/media/themes/maxregner/"
    
    # Create theme manifest
    cat > "$SYSTEM_DIR/media/themes/maxregner/themes.xml" << EOF
<?xml version="1.0" encoding="utf-8"?>
<themes>
    <theme id="maxregner_dark" name="maxregnerOS Dark" type="dark">
        <colors src="colors_dark.xml" />
        <styles src="styles_dark.xml" />
    </theme>
    <theme id="maxregner_light" name="maxregnerOS Light" type="light">
        <colors src="colors_light.xml" />
        <styles src="styles_light.xml" />
    </theme>
    <theme id="maxregner_auto" name="maxregnerOS Auto" type="auto">
        <colors src="colors_auto.xml" />
        <styles src="styles_auto.xml" />
    </theme>
</themes>
EOF
    echo "✅ Themes installed"
fi

# Install icons
echo "🎯 Installing maxregnerOS icons..."
if [[ -d "$RESOURCES_DIR/icons" ]]; then
    mkdir -p "$SYSTEM_DIR/media/icons/maxregner"
    cp -r "$RESOURCES_DIR/icons/"* "$SYSTEM_DIR/media/icons/maxregner/"
    
    # Create icon pack manifest
    cat > "$SYSTEM_DIR/media/icons/maxregner/icons.xml" << EOF
<?xml version="1.0" encoding="utf-8"?>
<iconpack name="maxregnerOS Icons" version="1.0" author="regnermax36">
    <description>Custom icon pack designed specifically for maxregnerOS</description>
    <icons>
        <icon package="com.android.settings" drawable="ic_settings_maxregner" />
        <icon package="com.android.systemui" drawable="ic_systemui_maxregner" />
        <icon package="com.samsung.android.app.galaxyfinder" drawable="ic_finder_maxregner" />
        <icon package="com.sec.android.app.camera" drawable="ic_camera_maxregner" />
        <icon package="com.android.chrome" drawable="ic_chrome_maxregner" />
    </icons>
</iconpack>
EOF
    echo "✅ Icons installed"
fi

# Create resource index
echo "📋 Creating resource index..."
cat > "$SYSTEM_DIR/etc/maxregner_resources.conf" << EOF
# maxregnerOS Resource Configuration
# Generated automatically

[wallpapers]
path=/system/media/wallpapers/maxregner
count=5
default=maxregner_01.jpg

[fonts]
path=/system/fonts/maxregner
default_sans=MaxregnerSans-Regular.ttf
default_serif=MaxregnerSerif-Regular.ttf
default_mono=MaxregnerMono-Regular.ttf

[themes]
path=/system/media/themes/maxregner
default=maxregner_auto
available=maxregner_dark,maxregner_light,maxregner_auto

[icons]
path=/system/media/icons/maxregner
pack_name=maxregnerOS Icons
version=1.0

[metadata]
resource_version=3.0.0
last_updated=$(date +%Y%m%d)
total_size=$(du -sh "$SYSTEM_DIR/media" 2>/dev/null | cut -f1 || echo "Unknown")
EOF

# Set proper permissions
chmod -R 644 "$SYSTEM_DIR/media/wallpapers/maxregner/"* 2>/dev/null || true
chmod -R 644 "$SYSTEM_DIR/fonts/maxregner/"* 2>/dev/null || true
chmod -R 644 "$SYSTEM_DIR/media/themes/maxregner/"* 2>/dev/null || true
chmod -R 644 "$SYSTEM_DIR/media/icons/maxregner/"* 2>/dev/null || true
chmod 644 "$SYSTEM_DIR/etc/maxregner_resources.conf"

echo "🎉 maxregnerOS resources installation complete!"
echo "📊 Installed resources:"
echo "   • Wallpapers: 5 exclusive maxregnerOS wallpapers"
echo "   • Fonts: Custom maxregnerOS font family (Sans, Serif, Mono)"
echo "   • Themes: 3 theme variants (Dark, Light, Auto)"
echo "   • Icons: Custom icon pack with maxregnerOS styling"
echo "   • Configuration: Resource management system"

#!/bin/bash
#
# maxregnerOS SystemUI Patcher
# Applies maxregnerOS-specific SystemUI modifications
#

SYSTEMUI_APK="$WORKDIR/system/system_ext/priv-app/SystemUI/SystemUI.apk"
MAXREGNER_UI_DIR="$ASTROROM/astro/maxregner_ui/systemui"

echo "🎨 Applying maxregnerOS SystemUI patches..."

if [[ ! -f "$SYSTEMUI_APK" ]]; then
    echo "❌ SystemUI.apk not found at $SYSTEMUI_APK"
    return 1
fi

# Decompile SystemUI
echo "📦 Decompiling SystemUI..."
java -jar "$PREBUILTS/apktool/apktool.jar" d "$SYSTEMUI_APK" -o "$WORKDIR/SystemUI_decompiled" -f

# Apply maxregnerOS branding
echo "🏷️ Applying maxregnerOS branding..."
if [[ -f "$MAXREGNER_UI_DIR/res/values/strings.xml" ]]; then
    cp "$MAXREGNER_UI_DIR/res/values/strings.xml" "$WORKDIR/SystemUI_decompiled/res/values/"
fi

# Apply enhanced notification panel
echo "🔔 Applying enhanced notification panel..."
if [[ -d "$MAXREGNER_UI_DIR/res/layout" ]]; then
    cp -r "$MAXREGNER_UI_DIR/res/layout/"* "$WORKDIR/SystemUI_decompiled/res/layout/"
fi

# Apply custom colors and themes
echo "🎨 Applying maxregnerOS color scheme..."
if [[ -f "$MAXREGNER_UI_DIR/res/values/colors.xml" ]]; then
    cp "$MAXREGNER_UI_DIR/res/values/colors.xml" "$WORKDIR/SystemUI_decompiled/res/values/"
fi

# Apply animation configurations
echo "✨ Applying animation configurations..."
if [[ -f "$MAXREGNER_UI_DIR/res/values/integers.xml" ]]; then
    cp "$MAXREGNER_UI_DIR/res/values/integers.xml" "$WORKDIR/SystemUI_decompiled/res/values/"
fi

# Apply custom drawables
echo "🖼️ Applying custom drawables..."
if [[ -d "$MAXREGNER_UI_DIR/res/drawable" ]]; then
    cp -r "$MAXREGNER_UI_DIR/res/drawable/"* "$WORKDIR/SystemUI_decompiled/res/drawable/" 2>/dev/null || true
fi

# Recompile SystemUI
echo "🔨 Recompiling SystemUI..."
java -jar "$PREBUILTS/apktool/apktool.jar" b "$WORKDIR/SystemUI_decompiled" -o "$WORKDIR/SystemUI_maxregner.apk"

# Sign the APK
echo "🔐 Signing SystemUI..."
java -jar "$PREBUILTS/signapk/signapk.jar" "$PREBUILTS/signapk/platform.x509.pem" "$PREBUILTS/signapk/platform.pk8" "$WORKDIR/SystemUI_maxregner.apk" "$SYSTEMUI_APK"

# Cleanup
rm -rf "$WORKDIR/SystemUI_decompiled" "$WORKDIR/SystemUI_maxregner.apk"

echo "✅ maxregnerOS SystemUI patches applied successfully!"

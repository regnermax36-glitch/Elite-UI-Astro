#!/bin/bash
#
# maxregnerOS Animation System Installer
# Applies all animation enhancements to the ROM
#

ANIMATIONS_DIR="$ASTROROM/astro/maxregner_animations"
FRAMEWORK_JAR="$WORKDIR/system/framework/framework.jar"
SERVICES_JAR="$WORKDIR/system/framework/services.jar"

echo "✨ Applying maxregnerOS Animation System..."

# Apply boot animation
echo "🚀 Installing custom boot animation..."
if [[ -f "$ANIMATIONS_DIR/boot_animation/bootanimation.zip" ]]; then
    cp "$ANIMATIONS_DIR/boot_animation/bootanimation.zip" "$WORKDIR/system/media/"
    echo "✅ Boot animation installed"
else
    echo "⚠️ Boot animation not found, creating default..."
    "$ANIMATIONS_DIR/boot_animation/create_boot_animation.sh"
fi

# Apply framework animations
echo "🔧 Patching framework for enhanced animations..."
if [[ -f "$FRAMEWORK_JAR" ]]; then
    # Backup original framework
    cp "$FRAMEWORK_JAR" "$FRAMEWORK_JAR.backup"
    
    # Apply animation patches using smali
    java -jar "$PREBUILTS/smali/baksmali.jar" d "$FRAMEWORK_JAR" -o "$WORKDIR/framework_smali"
    
    # Apply animation interpolator patches
    if [[ -d "$ANIMATIONS_DIR/framework/smali_patches" ]]; then
        echo "📝 Applying animation interpolator patches..."
        cp -r "$ANIMATIONS_DIR/framework/smali_patches/"* "$WORKDIR/framework_smali/"
    fi
    
    # Rebuild framework
    java -jar "$PREBUILTS/smali/smali.jar" a "$WORKDIR/framework_smali" -o "$WORKDIR/classes.dex"
    
    # Update framework.jar
    zip -j "$FRAMEWORK_JAR" "$WORKDIR/classes.dex"
    
    # Cleanup
    rm -rf "$WORKDIR/framework_smali" "$WORKDIR/classes.dex"
    echo "✅ Framework animation patches applied"
fi

# Apply system transition animations
echo "🎬 Installing system transition animations..."
if [[ -d "$ANIMATIONS_DIR/transitions" ]]; then
    # Copy transition animations to system
    mkdir -p "$WORKDIR/system/media/animations"
    cp -r "$ANIMATIONS_DIR/transitions/"* "$WORKDIR/system/media/animations/"
    echo "✅ System transitions installed"
fi

# Apply visual effects
echo "🌟 Installing visual effects..."
if [[ -d "$ANIMATIONS_DIR/effects" ]]; then
    # Copy effect resources
    mkdir -p "$WORKDIR/system/media/effects"
    cp -r "$ANIMATIONS_DIR/effects/"* "$WORKDIR/system/media/effects/"
    echo "✅ Visual effects installed"
fi

# Update animation configuration
echo "⚙️ Configuring animation settings..."
ANIMATION_CONFIG="$WORKDIR/system/etc/maxregner_animations.conf"
cat > "$ANIMATION_CONFIG" << EOF
# maxregnerOS Animation Configuration
# Generated automatically - do not edit manually

# Animation Scale Factors
window_animation_scale=1.0
transition_animation_scale=1.0
animator_duration_scale=1.0

# Performance Settings
hardware_acceleration=true
gpu_rendering=true
vsync_enabled=true
frame_pacing=intelligent

# Feature Flags
boot_animation_enabled=true
system_transitions_enabled=true
visual_effects_enabled=true
micro_interactions_enabled=true

# Display Optimization
high_refresh_rate_optimization=true
adaptive_refresh_rate=true
motion_smoothness=enhanced

# maxregnerOS Specific
maxregner_branding=true
custom_interpolators=true
enhanced_physics=true
EOF

echo "✅ Animation configuration created"

# Set proper permissions
chmod 644 "$WORKDIR/system/media/bootanimation.zip" 2>/dev/null || true
chmod -R 644 "$WORKDIR/system/media/animations/"* 2>/dev/null || true
chmod -R 644 "$WORKDIR/system/media/effects/"* 2>/dev/null || true
chmod 644 "$ANIMATION_CONFIG"

echo "🎉 maxregnerOS Animation System installation complete!"
echo "📊 Animation features:"
echo "   • Custom boot animation with maxregnerOS branding"
echo "   • Enhanced system transitions with spring physics"
echo "   • GPU-accelerated visual effects"
echo "   • 120Hz+ display optimization"
echo "   • Intelligent frame pacing"

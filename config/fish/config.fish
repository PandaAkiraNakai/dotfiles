source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

# Android SDK + Flutter
set -gx ANDROID_HOME $HOME/Android/Sdk
set -gx ANDROID_SDK_ROOT $ANDROID_HOME
set -gx JAVA_HOME /usr/lib/jvm/java-21-openjdk
set -gx FLUTTER_HOME $HOME/flutter
fish_add_path $FLUTTER_HOME/bin
fish_add_path $ANDROID_HOME/cmdline-tools/latest/bin
fish_add_path $ANDROID_HOME/platform-tools
fish_add_path $ANDROID_HOME/emulator
fish_add_path $JAVA_HOME/bin
set -gx CHROME_EXECUTABLE /usr/bin/chromium

# starship prompt (cyberpunk / netrunner)
if status is-interactive
    and command -q starship
    starship init fish | source
end

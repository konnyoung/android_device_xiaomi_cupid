#
# SPDX-License-Identifier: Apache-2.0
#

# vendor/xiaomi/miuicamera-cupid ships MiuiCamera.apk split in parts
# (MiuiCamera.apk.00.part, .01.part, ...) and joins them with a helper
# from vendor/avium that other ROMs don't have. Join them here instead.
for part0 in $(find vendor/xiaomi/miuicamera-cupid -name '*.00.part' 2>/dev/null); do
    target="${part0%.00.part}"
    if [ ! -f "$target" ] || [ -n "$(find "${target}".*.part -newer "$target" 2>/dev/null)" ]; then
        cat "${target}".*.part > "$target"
        echo "cupid: merged $target"
    fi
done
unset part0 target

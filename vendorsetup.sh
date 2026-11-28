#
#	This file is part of the OrangeFox Recovery Project
# 	Copyright (C) 2020-2026 The OrangeFox Recovery Project
#
#	OrangeFox is free software: you can redistribute it and/or modify
#	it under the terms of the GNU General Public License as published by
#	the Free Software Foundation, either version 3 of the License, or
#	any later version.
#
#	OrangeFox is distributed in the hope that it will be useful,
#	but WITHOUT ANY WARRANTY; without even the implied warranty of
#	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#	GNU General Public License for more details.
#
# 	This software is released under GPL version 3 or any later version.
#	See <http://www.gnu.org/licenses/>.
#
# 	Please maintain this if you use this script or any part of it
#
FDEVICE="guacamole"

fox_get_target_device() {
	local chkdev=$(echo "$BASH_SOURCE" | grep -w "$FDEVICE")
	if [ -n "$chkdev" ]; then
		FOX_BUILD_DEVICE="$FDEVICE"
	else
		chkdev=$(set | grep BASH_ARGV | grep -w "$FDEVICE")
		[ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
	fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
	fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
	export TW_DEFAULT_LANGUAGE="en"
	export LC_ALL="C"
	export ALLOW_MISSING_DEPENDENCIES=true

	# OnePlus 7 Pro (guacamole) Specific - A/B Recovery-as-Boot
	export FOX_AB_DEVICE=1
	export FOX_VIRTUAL_AB_DEVICE=0
	export TARGET_DEVICE_ALT="guacamoleb,guacamolec,OnePlus7Pro,OnePlus7ProNR"
	export OF_TARGET_DEVICES="guacamole,guacamoleb,guacamolec,OnePlus7Pro,OnePlus7ProNR"

	# OrangeFox fox_12.1 (R12) Build Metadata
	export FOX_MAINTAINER_PATCH_VERSION="${FOX_MAINTAINER_PATCH_VERSION:-1}"
	export FOX_BUILD_TYPE="${FOX_BUILD_TYPE:-Unofficial}"
	export OF_MAINTAINER="${OF_MAINTAINER:-CustomBuild}"

	# Shell & Binary Tools
	export FOX_USE_BASH_SHELL=1
	export FOX_ASH_IS_BASH=1
	export FOX_USE_TAR_BINARY=1
	export FOX_USE_SED_BINARY=1
	export FOX_USE_XZ_UTILS=1
	export FOX_USE_NANO_EDITOR=1
	export FOX_USE_LZ4_BINARY=1
	export FOX_USE_ZSTD_BINARY=1
	export FOX_DELETE_AROMAFM=1
	export FOX_ENABLE_APP_MANAGER=1

	# Backup & Encryption / Decryption
	export OF_QUICK_BACKUP_LIST="/boot;/data;"
	export OF_SKIP_MULTIUSER_FOLDERS_BACKUP=1
	export OF_RUN_POST_FORMAT_PROCESS=1
	export OF_FIX_DECRYPTION_ON_DATA_MEDIA=1
	export FOX_BUGGED_AOSP_ARB_WORKAROUND="1546300800"

	# Non-MIUI Device Settings
	export OF_NO_MIUI_PATCH_WARNING=1
	export OF_DISABLE_MIUI_OTA_BY_DEFAULT=1

	# Screen Settings (OnePlus 7 Pro: 1440x3120, 19.5:9, Pop-up camera / No notch)
	export OF_SCREEN_H=2340
	export OF_STATUS_H=80
	export OF_STATUS_INDENT_LEFT=48
	export OF_STATUS_INDENT_RIGHT=48
	export OF_HIDE_NOTCH=0
	export OF_CLOCK_POS=1
	export OF_ALLOW_DISABLE_NAVBAR=0

	# Log build VARs if requested
	if [ -n "$FOX_BUILD_LOG_FILE" -a -f "$FOX_BUILD_LOG_FILE" ]; then
		export | grep "FOX" >> "$FOX_BUILD_LOG_FILE"
		export | grep "OF_" >> "$FOX_BUILD_LOG_FILE"
		export | grep "TARGET_" >> "$FOX_BUILD_LOG_FILE"
		export | grep "TW_" >> "$FOX_BUILD_LOG_FILE"
	fi
fi

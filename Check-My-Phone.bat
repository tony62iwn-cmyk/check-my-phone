@echo off
title Check My Phone - by Tony
echo =====================================
echo  CHECK MY PHONE
echo  Before GSI / DSU / flashing
echo =====================================
echo.
echo Copy Platform-Tools files in this folder first.
echo Connect phone with USB debugging ON.
echo.
pause

echo.
echo [1] ADB device:
adb devices
echo.
echo [2] Phone model:
adb shell getprop ro.product.model
adb shell getprop ro.product.device
echo.
echo [3] Android version:
adb shell getprop ro.build.version.release
echo Security patch:
adb shell getprop ro.build.version.security_patch
echo.
echo [4] Slot:
adb shell getprop ro.boot.slot_suffix
echo _a = Slot A, _b = Slot B, empty = No-Slot
echo.
echo [5] Architecture:
adb shell getprop ro.product.cpu.abi
echo.
echo [6] Treble support:
adb shell getprop ro.treble.enabled
echo true = Treble yes
echo.
echo [7] A/B update:
adb shell getprop ro.build.ab_update
echo true = A/B phone
echo.
echo [8] VNDK version:
adb shell getprop ro.vndk.version
echo GSI Android version should be same or newer than VNDK base.
echo.
echo [9] Dynamic partitions:
adb shell getprop ro.boot.dynamic_partitions
echo true = DSU possible
echo.
echo [10] Battery:
adb shell dumpsys battery | findstr level
echo.
echo [11] Free storage:
adb shell df /data
echo.
echo =====================================
echo  VERDICT: Treble true + arm64 + A/B = arm64-ab GSI
 echo  No-Slot = arm64-aonly GSI. Old patch GSI = DSU may fail.
 echo.
 echo  Now reboot to bootloader and check:
echo  fastboot getvar current-slot
echo  fastboot getvar unlocked
echo =====================================
echo.
pause

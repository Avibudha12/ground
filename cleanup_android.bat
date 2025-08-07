@echo off
echo Cleaning up Android directory...

REM Remove IDE-specific files
if exist "android\futsal_booking_app_android.iml" del "android\futsal_booking_app_android.iml"

REM Remove empty google-services.json (keep the one with content)
if exist "android\app\google-services.json" (
    for %%A in ("android\app\google-services.json") do if %%~zA==0 del "%%A"
)

REM Clean .gradle cache (optional - will be regenerated)
if exist "android\.gradle" rmdir /s /q "android\.gradle"

REM Clean build directories (will be regenerated)
if exist "android\app\build" rmdir /s /q "android\app\build"

echo Android cleanup completed!
echo.
echo Essential Android files kept:
echo - android/app/src/main/AndroidManifest.xml
echo - android/app/src/main/kotlin/com/example/futsal_booking_app/MainActivity.kt
echo - android/app/src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java
echo - android/app/src/main/res/ (app resources)
echo - android/app/build.gradle
echo - android/build.gradle
echo - android/settings.gradle
echo - android/gradle.properties
echo - android/gradlew
echo - android/gradlew.bat 
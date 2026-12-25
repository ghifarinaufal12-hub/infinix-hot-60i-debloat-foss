@echo off
title Infinix Hot 60i - De-XOS & Partial De-Google

echo Checking ADB connection...
adb devices
echo.
echo Make sure your device shows "device" (not "unauthorized").
pause

echo.
echo ==========================================
echo  [1/3] Removing XOS Ads, Stores & Telemetry
echo ==========================================
adb shell pm uninstall --user 0 com.transsnet.store
adb shell pm uninstall --user 0 net.bat.store
adb shell pm uninstall --user 0 com.transsion.plat.appupdate
adb shell pm uninstall --user 0 com.transsion.magazineservice.xos
adb shell pm uninstall --user 0 com.transsion.chromecustomization
adb shell pm uninstall --user 0 com.transsion.statisticalsales
adb shell pm uninstall --user 0 com.transsion.stasticalsales
adb shell pm uninstall --user 0 com.idea.questionnaire
adb shell pm uninstall --user 0 com.transsion.uxdetector
adb shell pm uninstall --user 0 com.transsion.personalizedService.hios
adb shell pm uninstall --user 0 com.transsion.personalizedService.xos
adb shell pm uninstall --user 0 com.inmobi.installer

echo.
echo ==========================================
echo  [2/3] Removing XOS Bloat, AI & Preloads
echo ==========================================
adb shell pm uninstall --user 0 com.infinix.xpark
adb shell pm uninstall --user 0 com.trassion.infinix.xclub
adb shell pm uninstall --user 0 com.transsion.infinix.xclub
adb shell pm uninstall --user 0 com.talpa.hibrowser
adb shell pm uninstall --user 0 com.transsion.phoenix
adb shell pm uninstall --user 0 com.afmobi.boomplayer
adb shell pm uninstall --user 0 com.talpa.hiservice
adb shell pm uninstall --user 0 com.talpa.share
adb shell pm uninstall --user 0 com.infinix.xshare
adb shell pm uninstall --user 0 com.transsion.letswitch
adb shell pm uninstall --user 0 com.transsion.onekeytransfer
adb shell pm uninstall --user 0 com.transsion.carlcare
adb shell pm uninstall --user 0 com.transsion.repaircard
adb shell pm uninstall --user 0 com.transsion.trancare
adb shell pm uninstall --user 0 com.transsion.manualguide
adb shell pm uninstall --user 0 com.transsion.wezone
adb shell pm uninstall --user 0 com.transsion.hiparty
adb shell pm uninstall --user 0 com.transsion.magicshow
adb shell pm uninstall --user 0 com.transsion.ar.arcanvas
adb shell pm uninstall --user 0 com.transsion.arbusiness.infinix
adb shell pm uninstall --user 0 com.transsion.cutepet
adb shell pm uninstall --user 0 com.transsion.childmode
adb shell pm uninstall --user 0 com.transsion.healthlife
adb shell pm uninstall --user 0 com.zaz.translate
adb shell pm uninstall --user 0 com.facemoji.lite.transsion
adb shell pm uninstall --user 0 tech.palm.id
adb shell pm uninstall --user 0 com.transsion.cloudserver
adb shell pm uninstall --user 0 com.geniex.vsimhelper
adb shell pm uninstall --user 0 com.spotify.music
adb shell pm uninstall --user 0 cn.wps.moffice.lite.abroad.transsion

adb shell pm uninstall --user 0 com.transsion.folax
adb shell pm uninstall --user 0 com.transsion.aivoiceassistant
adb shell pm uninstall --user 0 com.transsion.overlay.aivoiceassistant
adb shell pm uninstall --user 0 com.transsion.kolun.assistant
adb shell pm uninstall --user 0 com.transsion.kolun.aiservice
adb shell pm uninstall --user 0 com.transsion.aiwriting
adb shell pm uninstall --user 0 com.transsion.aiassistantlifestyle
adb shell pm uninstall --user 0 com.transsion.ella
adb shell pm uninstall --user 0 com.transsion.smartrecognition
adb shell pm uninstall --user 0 com.transsion.livecaption

adb shell pm uninstall --user 0 com.transsion.livewallpaper.colorart
adb shell pm uninstall --user 0 com.transsion.livewallpaper.fake3d
adb shell pm uninstall --user 0 com.transsion.livewallpaper.magictouch
adb shell pm uninstall --user 0 com.transsion.livewallpaper.mondrian
adb shell pm uninstall --user 0 com.transsion.livewallpaper.page
adb shell pm uninstall --user 0 com.transsion.livewallpaper.pictorial
adb shell pm uninstall --user 0 com.transsion.livewallpaper.theme
adb shell pm uninstall --user 0 com.transsion.livewallpaper.volcano
adb shell pm uninstall --user 0 com.transsion.livewallpaper.wakeup_mirror

adb shell pm uninstall --user 0 com.facebook.appmanager
adb shell pm uninstall --user 0 com.facebook.services
adb shell pm uninstall --user 0 com.facebook.system
adb shell pm uninstall --user 0 com.facebook.katana

echo.
echo ==========================================
echo  [3/3] Partial De-Google (Telemetry & Bloat)
echo ==========================================
adb shell pm uninstall --user 0 com.google.android.googlequicksearchbox
adb shell pm uninstall --user 0 com.google.android.apps.googleassistant
adb shell pm uninstall --user 0 com.google.android.as
adb shell pm uninstall --user 0 com.google.android.as.oss
adb shell pm uninstall --user 0 com.google.android.apps.wellbeing
adb shell pm uninstall --user 0 com.google.android.feedback
adb shell pm uninstall --user 0 com.google.android.partnersetup
adb shell pm uninstall --user 0 com.google.android.gms.location.history
adb shell pm uninstall --user 0 com.google.android.apps.safetyhub
adb shell pm uninstall --user 0 com.google.android.apps.restore
adb shell pm uninstall --user 0 com.google.android.onetimeinitializer
adb shell pm uninstall --user 0 com.google.android.printservice.recommendation
adb shell pm uninstall --user 0 com.google.android.videos
adb shell pm uninstall --user 0 com.google.android.apps.youtube.music
adb shell pm uninstall --user 0 com.google.android.apps.tachyon
adb shell pm uninstall --user 0 com.google.android.apps.magazines
adb shell pm uninstall --user 0 com.google.android.apps.books
adb shell pm uninstall --user 0 com.google.android.play.games
adb shell pm uninstall --user 0 com.google.android.apps.docs

echo.
echo ==========================================
echo  [Optional] Remove "REM " to uninstall
echo ==========================================
REM adb shell pm uninstall --user 0 com.android.chrome
REM adb shell pm uninstall --user 0 com.google.android.youtube
REM adb shell pm uninstall --user 0 com.google.android.apps.photos
REM adb shell pm uninstall --user 0 com.google.android.gm
REM adb shell pm uninstall --user 0 com.google.android.apps.maps
REM adb shell pm uninstall --user 0 com.google.android.projection.gearhead
REM adb shell pm uninstall --user 0 com.transsion.phonemaster
REM adb shell pm uninstall --user 0 com.gallery20
REM adb shell pm uninstall --user 0 com.aigallery.videoeditor
REM adb shell pm uninstall --user 0 com.transsion.filemanagerx
REM adb shell pm uninstall --user 0 com.transsion.smartpanel
REM adb shell pm uninstall --user 0 com.transsion.dynamicbar
REM adb shell pm uninstall --user 0 com.transsion.dynamicbar.overlay
REM adb shell pm uninstall --user 0 com.transsion.gamespace.app
REM adb shell pm uninstall --user 0 com.transsion.notebook
REM adb shell pm uninstall --user 0 com.asa.xnotelite
REM adb shell pm uninstall --user 0 com.transsion.soundrecorder
REM adb shell pm uninstall --user 0 com.funbase.xradio
REM adb shell pm uninstall --user 0 com.transsion.fmradio

echo.
echo Debloating complete! Please reboot your Infinix Hot 60i.
pause
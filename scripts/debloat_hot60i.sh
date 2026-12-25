#!/usr/bin/env bash
set -u

if ! command -v adb >/dev/null 2>&1; then
  echo "Error: 'adb' not found in PATH. Install Android Platform Tools first."
  exit 1
fi

if ! adb get-state >/dev/null 2>&1; then
  echo "Error: No authorized ADB device found. Enable USB Debugging and accept the prompt on your phone."
  exit 1
fi

PACKAGES=(
  # --- XOS Ads, Stores & Telemetry ---
  "com.transsnet.store"
  "net.bat.store"
  "com.transsion.plat.appupdate"
  "com.transsion.magazineservice.xos"
  "com.transsion.chromecustomization"
  "com.transsion.statisticalsales"
  "com.transsion.stasticalsales"
  "com.idea.questionnaire"
  "com.transsion.uxdetector"
  "com.transsion.personalizedService.hios"
  "com.transsion.personalizedService.xos"
  "com.inmobi.installer"

  # --- XOS Bloat & Preloads ---
  "com.infinix.xpark"
  "com.trassion.infinix.xclub"
  "com.transsion.infinix.xclub"
  "com.talpa.hibrowser"
  "com.transsion.phoenix"
  "com.afmobi.boomplayer"
  "com.talpa.hiservice"
  "com.talpa.share"
  "com.infinix.xshare"
  "com.transsion.letswitch"
  "com.transsion.onekeytransfer"
  "com.transsion.carlcare"
  "com.transsion.repaircard"
  "com.transsion.trancare"
  "com.transsion.manualguide"
  "com.transsion.wezone"
  "com.transsion.hiparty"
  "com.transsion.magicshow"
  "com.transsion.ar.arcanvas"
  "com.transsion.arbusiness.infinix"
  "com.transsion.cutepet"
  "com.transsion.childmode"
  "com.transsion.healthlife"
  "com.zaz.translate"
  "com.facemoji.lite.transsion"
  "tech.palm.id"
  "com.transsion.cloudserver"
  "com.geniex.vsimhelper"
  "com.spotify.music"
  "cn.wps.moffice.lite.abroad.transsion"

  # --- XOS AI & Assistants ---
  "com.transsion.folax"
  "com.transsion.aivoiceassistant"
  "com.transsion.overlay.aivoiceassistant"
  "com.transsion.kolun.assistant"
  "com.transsion.kolun.aiservice"
  "com.transsion.aiwriting"
  "com.transsion.aiassistantlifestyle"
  "com.transsion.ella"
  "com.transsion.smartrecognition"
  "com.transsion.livecaption"

  # --- XOS Live Wallpapers ---
  "com.transsion.livewallpaper.colorart"
  "com.transsion.livewallpaper.fake3d"
  "com.transsion.livewallpaper.magictouch"
  "com.transsion.livewallpaper.mondrian"
  "com.transsion.livewallpaper.page"
  "com.transsion.livewallpaper.pictorial"
  "com.transsion.livewallpaper.theme"
  "com.transsion.livewallpaper.volcano"
  "com.transsion.livewallpaper.wakeup_mirror"

  # --- Meta / Facebook Stubs ---
  "com.facebook.appmanager"
  "com.facebook.services"
  "com.facebook.system"
  "com.facebook.katana"

  # --- Partial De-Google (Telemetry & Bloat) ---
  "com.google.android.googlequicksearchbox"
  "com.google.android.apps.googleassistant"
  "com.google.android.as"
  "com.google.android.as.oss"
  "com.google.android.apps.wellbeing"
  "com.google.android.feedback"
  "com.google.android.partnersetup"
  "com.google.android.gms.location.history"
  "com.google.android.apps.safetyhub"
  "com.google.android.apps.restore"
  "com.google.android.onetimeinitializer"
  "com.google.android.printservice.recommendation"
  "com.google.android.videos"
  "com.google.android.apps.youtube.music"
  "com.google.android.apps.tachyon"
  "com.google.android.apps.magazines"
  "com.google.android.apps.books"
  "com.google.android.play.games"
  "com.google.android.apps.docs"

  # === OPTIONAL (Uncomment to remove) ===
  # "com.android.chrome"                       # Install Cromite/IronFox first!
  # "com.google.android.youtube"               # Replace with PipePipe
  # "com.google.android.apps.photos"
  # "com.google.android.gm"                    # Replace with Thunderbird
  # "com.google.android.apps.maps"             # Replace with CoMaps
  # "com.google.android.projection.gearhead"   # Android Auto
  # "com.transsion.phonemaster"                # Disables XHide & App Lock
  # "com.gallery20"                            # Replace with Fossify Gallery / Aves
  # "com.aigallery.videoeditor"
  # "com.transsion.filemanagerx"               # Replace with Material Files
  # "com.transsion.smartpanel"
  # "com.transsion.dynamicbar"
  # "com.transsion.dynamicbar.overlay"
  # "com.transsion.gamespace.app"
  # "com.transsion.notebook"
  # "com.asa.xnotelite"
  # "com.transsion.soundrecorder"
  # "com.funbase.xradio"
  # "com.transsion.fmradio"
)

for pkg in "${PACKAGES[@]}"; do
  echo -n "Removing $pkg -> "
  adb shell pm uninstall --user 0 "$pkg"
done

echo "Done! Reboot your Infinix Hot 60i."
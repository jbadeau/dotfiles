#!/bin/bash
# Default apps for file types. Re-runs whenever this file changes.
# Uses utiluti (the modern macOS API); duti is silently ignored on recent macOS
# for types that Apple's own apps (QuickTime, TV) claim.
set -euo pipefail
export PATH="/opt/homebrew/bin:$PATH"

VLC=org.videolan.vlc

# Video: open everything with VLC
for uti in public.movie public.video public.mpeg-4 public.mpeg com.apple.quicktime-movie \
           com.apple.m4v-video public.avi com.microsoft.windows-media-wmv org.matroska.mkv \
           org.webmproject.webm public.3gpp public.mpeg-2-transport-stream; do
  utiluti type set "$uti" "$VLC" >/dev/null || echo "could not set $uti"
done

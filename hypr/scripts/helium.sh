#!/bin/bash
# Helium browser launcher used by the Super+W binding.
# Scale, ozone, renderer limit, and GPU/VA-API flags live in ~/.config/helium-browser-flags.conf.
# Extra arguments are passed through to Helium.
exec helium-browser \
  --disable-background-networking --disable-component-update --no-first-run \
  --disable-search-engine-choice-screen \
  --disable-features=ChromeWhatsNewUI,TranslateUI,MediaRouter,OptimizationGuideModelDownloading \
  "$@"

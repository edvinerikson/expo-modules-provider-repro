#!/bin/sh
# Generates the iOS modules provider for this app and lists the module classes in it.
set -e
node --no-warnings --eval "require('expo/bin/autolinking')" expo-modules-autolinking \
  generate-modules-provider --target "$PWD/ExpoModulesProvider.swift" \
  --platform apple --target-platform ios \
  --packages expo expo-application expo-asset expo-constants expo-haptics 2>/dev/null
echo "Project path: $(pwd -P)"
grep -oE "[A-Za-z]+::[A-Za-z]+\.self" ExpoModulesProvider.swift | sort -u

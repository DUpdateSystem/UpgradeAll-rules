#!/bin/upa-lua v1
-- Cross-platform UpgradeAll.
local github_releases = require("luaclass.github_releases")

return github_releases.package {
  name = "UpgradeAll",
  owner = "DUpdateSystem",
  repo = "UpgradeAll",
  android_package = "net.xzos.upgradeall",
  assets = {
    android = {
      ["arm64-v8a"] = "^UpgradeAll_[0-9][0-9A-Za-z_.+-]*-arm64-v8a[.]apk$",
      ["armeabi-v7a"] = "^UpgradeAll_[0-9][0-9A-Za-z_.+-]*-armeabi-v7a[.]apk$",
      x86_64 = "^UpgradeAll_[0-9][0-9A-Za-z_.+-]*-x86_64[.]apk$",
      universal = "^UpgradeAll_(.+-universal|[0-9]+([.][0-9]+)*(-(alpha|beta|rc)[0-9A-Za-z.]*)?)[.]apk$",
    },
    linux = {
      x86_64 = "^UpgradeAll-x86_64[.]AppImage$",
      aarch64 = "^UpgradeAll-aarch64[.]AppImage$",
    },
    macos = {
      aarch64 = "^UpgradeAll-macos-arm64[.]dmg$",
      x86_64 = "^UpgradeAll-macos-x86_64[.]dmg$",
    },
    windows = {
      x86_64 = "^UpgradeAll-windows-x86_64[.]exe$",
      aarch64 = "^UpgradeAll-windows-arm64[.]exe$",
    },
  },
  asset = {
    exclude = "-debug[.]apk$",
  },
}

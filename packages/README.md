# packages/ — UpgradeAll v1 官方 Lua 包仓库

本目录位于 `UpgradeAll-rules` 的 `lua-packages-v1` 分支，是按决策 D3 复用本仓库建立的
UpgradeAll v1 官方 getter Lua 包仓库。`packages/` 本身就是 getter 包仓库的根目录
（例如 `packages/android/github/<owner>/<repo>/<android_package>/`、
`packages/android/gitlab/<owner>/<repo>/<android_package>/`、`packages/android/coolapk/<android_package>/`、
`packages/android/google-play/<android_package>/`、`packages/android/github/<owner>/<repo>/magisk/<module_id>/`）。

## 旧规则保持不变

- 旧的 `rules/` 目录在本分支上与 `master` 完全一致，未被修改。
- 在 UpgradeAll v1 正式上线之前，**不要**把 `lua-packages-v1` 合并进 `master`。
  上线后再合并，届时旧 `rules/` 的处理另行决定。

## 生成方式

由 UpgradeAll 仓库 `rewrite/flutter-getter-spine` 分支上的
`tools/legacy_rules/convert_legacy_rules.py` 从本分支的 `rules/apps/*.json` 生成：

```sh
python3 tools/legacy_rules/convert_legacy_rules.py <UpgradeAll-rules checkout> packages
```

每个包目录包含 `metadata.jsonc` 和 `9999.lua`。脚本通过 getter 内置的
`luaclass.github_android_apk` / `luaclass.fdroid_android` 获取实时数据，因此
`metadata.jsonc` 为 `9999.lua` 声明了 `allow_free_network`。
`.convert-report.json` 是转换报告（逐条列出已转换与跳过的规则）。

GitLab 与酷安 CoolApk 规则是在 getter 合并 PR #94（`luaclass.gitlab_android_apk`）和
PR #95（`luaclass.coolapk_android_apk`）之后补充迁移的：沿用上面转换器的目录布局、
文件格式与注释约定，逐条从 `rules/apps/*.json` 手工生成，并同步更新了
`.convert-report.json`。当前转换器本身仍会把这两类规则记为跳过。
GitLab 包使用 `gitlab_android.package { name, android_package, owner, repo }`；
酷安包使用 `coolapk_android.package { name, package_name }`，按包名查询
`/v6/apk/detail?id=<package_name>`，因此 `MHWo.json` 的 `/game/` 链接同样适用。

Google Play 与 Magisk 模块规则是在 getter 合并 PR #100
（`luaclass.google_play_android_apk` 与 `luaclass.github_magisk_module`）之后补充迁移的，
同样沿用转换器的目录布局、文件格式与注释约定，并同步更新了 `.convert-report.json`。
Google Play 包使用 `google_play_android.package { name, package_name }`；
`MyerSplash.json` 的 `target_checker.extra_string` 误写为 `om.juniperphoton.myersplash`，
按其 Play 链接中的 `id=com.juniperphoton.myersplash` 修正。
Magisk 模块包使用 `github_magisk.package { name, owner, repo, module_id }`，
其中存储重定向、Sui 与 uperf 按发布附件情况增加了 `asset` 过滤（uperf 另设
`include_prereleases = true`）。

## 转换统计（基于 `master` `004ae42`，共 349 条规则）

已转换 **344** 条：

| 来源 | 数量 |
| --- | --- |
| GitHub（含 GitHub 加速 19 条） | 188 |
| 酷安 CoolApk | 41 |
| F-Droid | 16 |
| GitLab | 12 |
| Google Play | 79 |
| Magisk 模块（GitHub releases） | 8 |

跳过 **5** 条：

| 原因 | 数量 | 说明 |
| --- | --- | --- |
| 手机乐园（暂无 provider） | 3 | 已失效的来源 |
| Z直播官网（暂无 provider） | 1 | 已失效的来源 |
| 重复的包 ID | 1 | `SimpleGalleryPro.json` 与 `SimpleGallery.json` 指向同一包，保留后者 |

按决策 D4，alpha 版本必须包含 Google Play、酷安和 Magisk，作为桥接正常工作的证明；
酷安 41 条、Google Play 79 条和 Magisk 8 条均已迁移，alpha 规则缺口为 0。

`master` 上没有任何 IzzyOnDroid 规则。IzzyOnDroid hub 与
`TwoFactorAuthenticator_Izzy.json` 只存在于 `dev` / `maintenance/izzy-dev-catalog`，
而 `dev` 使用旧版规则格式，当前转换器无法读取。

## 手动维护的跨平台包

以下手工维护的包支持 Linux、macOS 和 Windows（由 `metadata.jsonc` 的 `platforms` 声明；UpgradeAll 还支持 Android），
不属于旧规则转换统计：

- `packages/generic/github/Niko1221/Strata/`：Strata，使用 `luaclass.github_releases`。
- `packages/generic/github/earendil-works/pi/`：Pi（npm `@earendil-works/pi-coding-agent`），
  依赖 `>=generic/nodejs-22.19.0`，依赖清理会保留仍被使用的 Node.js。
- `packages/generic/github/DUpdateSystem/UpgradeAll/`：UpgradeAll，使用单一
  `luaclass.github_releases` 脚本支持 Android、Linux、macOS 和 Windows，需要 getter
  `c6963f5` 或更新版本。
- `packages/generic/nodejs/`：Node.js，使用 `luaclass.nodejs_dist`。

这些包需要 getter `ad2c227` 或更新版本提供的上述 provider。

为兼容已有 Android 用户和旧版 getter，原有的
`packages/android/github/DUpdateSystem/UpgradeAll/net.xzos.upgradeall/` 保持不变，
已跟踪该包的用户不需要迁移。

## 校验状态

新增跨平台 UpgradeAll 包后，`getter --data-dir <dir> repo validate packages`（getter `c6963f5`）
对全部 348 个包通过：`valid: true`，`diagnostics: []`，`network_required: false`。


新增跨平台包后，`getter --data-dir <dir> repo validate packages`（getter `78b3853`）对全部 347 个包通过：`valid: true`，`diagnostics: []`，`network_required: false`。

以下为最初迁移 Android 包时的校验记录：

`getter --data-dir <dir> repo validate packages`（getter `c7c3b86`，已包含离线 stub provider host，
支持 GitHub、F-Droid、GitLab、酷安、Google Play 和 Magisk）对全部 344 个包通过：`valid: true`，`diagnostics: []`，
`network_required: false`，退出码 0。
（最初使用 getter `61f77a2` 校验时，204 个包都报 `package.lua_runtime`，原因是当时的离线校验
没有安装 provider stub，属于 getter 的已知缺口 M1，并非包本身的错误。）
getter 的包仓库根目录不要求 `metadata.jsonc`、`metadata/layout.conf` 或 `profiles/`，
因此这里没有添加这类仓库级元数据文件。

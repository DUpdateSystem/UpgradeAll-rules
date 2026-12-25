# packages/ — UpgradeAll v1 官方 Lua 包仓库

本目录位于 `UpgradeAll-rules` 的 `lua-packages-v1` 分支，是按决策 D3 复用本仓库建立的
UpgradeAll v1 官方 getter Lua 包仓库。`packages/` 本身就是 getter 包仓库的根目录
（例如 `packages/android/github/<owner>/<repo>/<android_package>/`、
`packages/android/gitlab/<owner>/<repo>/<android_package>/`、`packages/android/coolapk/<android_package>/`）。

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

## 转换统计（基于 `master` `004ae42`，共 349 条规则）

已转换 **257** 条：

| 来源 | 数量 |
| --- | --- |
| GitHub（含 GitHub 加速 19 条） | 188 |
| 酷安 CoolApk | 41 |
| F-Droid | 16 |
| GitLab | 12 |

跳过 **92** 条：

| 原因 | 数量 | 说明 |
| --- | --- | --- |
| Google Play（暂无 provider） | 79 | alpha 必须包含，待桥接 / provider 支持 |
| Magisk 模块（暂无 Magisk 包类型） | 8 | alpha 必须包含，待桥接 / provider 支持 |
| 手机乐园（暂无 provider） | 3 | 已失效的来源 |
| Z直播官网（暂无 provider） | 1 | 已失效的来源 |
| 重复的包 ID | 1 | `SimpleGalleryPro.json` 与 `SimpleGallery.json` 指向同一包，保留后者 |

按决策 D4，alpha 版本必须包含 Google Play、酷安和 Magisk，作为桥接正常工作的证明；
其中酷安的 41 条已经迁移；Google Play 79 条和 Magisk 8 条共 87 条目前仍是缺口，
需要在 alpha 之前补齐对应的桥接 / provider 支持。

`master` 上没有任何 IzzyOnDroid 规则。IzzyOnDroid hub 与
`TwoFactorAuthenticator_Izzy.json` 只存在于 `dev` / `maintenance/izzy-dev-catalog`，
而 `dev` 使用旧版规则格式，当前转换器无法读取。

## 校验状态

`getter --data-dir <dir> repo validate packages`（getter `361fa14`，已包含离线 stub provider host，
支持 GitHub、F-Droid、GitLab 和酷安）对全部 257 个包通过：`valid: true`，`diagnostics: []`，
`network_required: false`，退出码 0。
（最初使用 getter `61f77a2` 校验时，204 个包都报 `package.lua_runtime`，原因是当时的离线校验
没有安装 provider stub，属于 getter 的已知缺口 M1，并非包本身的错误。）
getter 的包仓库根目录不要求 `metadata.jsonc`、`metadata/layout.conf` 或 `profiles/`，
因此这里没有添加这类仓库级元数据文件。

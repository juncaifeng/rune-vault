# 架构

## 仓库结构

```
apps/desktop/          Rune 客户端（独立 workspace，固定 Rune rev）
vendor/passwd-core/    纯 Rust 核心：加密、存储、TOTP、同步、Native Messaging
scripts/verify.ps1     渲染快照 + 元素树断言（CI 与本地共用）
docs/                  产品、PRD、路线图、架构
.github/workflows/     CI 与 Release
```

## 运行时

```
main.rs      AppSpec（标题、尺寸、setup/poll/view/on_key）
state.rs     State + Msg + apply_msg，所有业务状态与副作用
pages.rs     解锁 / 列表 / 详情 / 编辑器
pages2.rs    设置 / TOTP / 类型等次级页面
favicon.rs   站点图标抓取与解码
nm.rs        Native Messaging host 注册
```

数据流是单向的：控件回调产生 `Msg` → `apply_msg` 修改 `State` 并调用 `passwd-core` → 下一帧 `view` 重新渲染。

## 数据与加密

- 库文件：`vault.db`（密文）+ 密钥槽（keyslot）
- KDF：Argon2id；AEAD：ChaCha20-Poly1305
- 主密码只在解锁期间存在于内存；锁定即丢弃派生密钥
- 数据目录可用 `PASSWD_DATA_DIR` 覆盖，便于测试与便携使用

## 键盘路由

Rune 的按键顺序：焦点控件 → `AppSpec::on_key`。全局快捷键只在控件未消费时触发，因此输入框里的 `Ctrl+K` 仍可被应用接管。

## 快照与断言

`scripts/verify.ps1` 用 `PASSWD_HEADLESS=1` 启动，走 `--snap` 路径直接渲染到 PNG，同时导出可访问性树 JSON。CI 断言：

- 5 张 PNG 均大于 8 KB（避免空白帧）
- 元素树中存在 `win-lock`、`items`、`detail-copy-primary`、`editor-pane`、`editor-save`

这让"UI 没坏"成为可验证的事实，而不是靠人眼看截图。

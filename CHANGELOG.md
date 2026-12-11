# 变更日志

## v0.3.0 — 首个产品版本

- 仓库从 rune-ui 参考实现收敛为产品仓库：`apps/desktop` + `vendor/passwd-core`
- 全局快捷键：`Ctrl+K` 搜索、`Ctrl+N` 新建、`Ctrl+L` 锁定
- 空库空状态：说明 + 「创建第一个条目」入口
- 品牌统一为 Rune Vault（窗口标题、托盘、文档）
- CI 迁到 GitHub Actions：rustfmt / lock / build+clippy+test / 渲染快照 / Release 打包
- 新增产品文档：PRODUCT / PRD / ROADMAP / SECURITY / CONTRIBUTING

## 继承自 rune-ui 0.2.6

- 三栏布局、条目增删改查、分类与标签筛选
- TOTP（含 otpauth 导入）
- Markdown 备注、类型化字段、审计日志、云端恢复
- Native Messaging host

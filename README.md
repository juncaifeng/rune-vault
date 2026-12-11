# Rune Vault

**本地优先的凭据管理器，为 Windows 打造。** 没有账号，没有云同步，没有遥测——你的密钥只存在一个加密文件里。

[![CI](https://github.com/juncaifeng/rune-vault/actions/workflows/ci.yml/badge.svg)](https://github.com/juncaifeng/rune-vault/actions/workflows/ci.yml)

Rune Vault 基于 [Rune](https://github.com/anomalyco/rune) 桌面 UI 构建：纯 Rust、原生渲染、键盘优先。

## 为什么再做一个人密码库

主流密码管理器默认把库放到云上，再卖你一个"零知识"的承诺。对开发者来说，很多密钥根本不该离开本机：API Key、数据库口令、SSH 私钥、内网地址。

Rune Vault 的取舍很直接：

| | 云端密码库 | Rune Vault |
|---|---|---|
| 账号 | 必须注册 | 不需要 |
| 同步 | 默认上云 | 默认本地，文件由你保管 |
| 数据形态 | 服务端数据库 | 单个加密文件 |
| 离线 | 部分受限 | 完全可用 |
| 遥测 | 通常有 | 没有 |

## 功能

- **加密库**：Argon2id 派生密钥，ChaCha20-Poly1305 加密，单文件存储
- **条目**：登录、API Key、自定义类型，支持字段与备注（Markdown）
- **TOTP**：内置验证码，支持导入 `otpauth://` URI
- **查找**：全文搜索、分类与标签筛选
- **锁定**：手动锁定、启动即锁、退出确认
- **备份**：设置页显示库文件路径，一键打开所在文件夹
- **浏览器联动**：Native Messaging host，可被本机扩展调用
- **无账号、无网络依赖**：默认不发起任何外部请求

## 截图

![条目列表](docs/screenshots/list.png)

![条目详情](docs/screenshots/detail.png)

以上截图由 CI 在 `windows-latest` 上真实渲染并断言元素树，每次 push 重新生成；也可在 Actions 的 `vault-snapshots` artifact 下载全部 5 张。

## 快捷键

| 快捷键 | 动作 |
|---|---|
| `Ctrl+K` | 聚焦搜索并全选 |
| `Ctrl+N` | 新建条目 |
| `Ctrl+L` | 立即锁定 |
| `Esc` | 关闭菜单 / 返回 |

## 快速开始

要求：Windows 10/11、Rust 1.99+、Visual Studio Build Tools。

```powershell
git clone https://github.com/juncaifeng/rune-vault.git
cd rune-vault\apps\desktop

# 用临时目录，避免碰真实数据
$env:PASSWD_DATA_DIR = "$env:TEMP\rune-vault-demo"
cargo run --locked
```

首次启动会引导创建密码库。数据目录可用 `PASSWD_DATA_DIR` 覆盖。

## 质量门禁

所有检查都在 GitHub Actions 上执行，本地只是同一套脚本的复现：

| Job | 证明什么 |
|---|---|
| `rustfmt` | 代码格式一致 |
| `Cargo.lock is current` | 依赖可确定性解析 |
| `Windows build + clippy + tests` | 能编译、无 clippy 错误、单测通过 |
| `Windows render smoke` | 真实渲染 5 张截图，可访问性树断言命中关键控件 |
| `Package Windows release` | 打 tag 后自动产出 Windows zip 并发布 Release |

本地一条命令复现：`pwsh -File scripts/ci-local.ps1`。

## 安全模型

详见 [SECURITY.md](SECURITY.md)。要点：

- 主密码不落盘，只用于 Argon2id 派生
- 库文件是密文；文件名、大小等元数据不在保护范围内
- 默认不联网；Native Messaging 仅在本机进程间通信
- 备份 = 复制那个库文件，恢复 = 放回去

## 产品文档

- [产品定义](docs/PRODUCT.md)
- [PRD（v0.3）](docs/PRD.md)
- [路线图](docs/ROADMAP.md)
- [架构说明](docs/ARCHITECTURE.md)
- [发布流程](docs/RELEASE.md)
- [贡献指南](CONTRIBUTING.md)

## 许可

MIT。Rune 框架与 `passwd-core` 的版权归各自作者所有。

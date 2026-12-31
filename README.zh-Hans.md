<p align="center"><img src="brand/final/app-icon-1024.png" width="80" height="80" alt=""></p>

<h1 align="center">NewFile</h1>

<p align="center">在当前访达文件夹里，右键就能新建文件。</p>
<p align="center"><a href="README.md">English</a> · <strong>简体中文</strong></p>
<p align="center"><a href="https://github.com/KamiyaShizumi/newfile/releases/latest/download/NewFile.dmg"><strong>下载 NewFile.dmg</strong></a> · <a href="https://github.com/KamiyaShizumi/newfile/releases/latest">版本说明</a> · <a href="https://github.com/KamiyaShizumi/newfile/releases/latest/download/NewFile.dmg.sha256">SHA-256 校验值</a></p>

在访达空白处点按右键，选 **新建文本文件**，文件就出现在当前文件夹。常写 Markdown 或 JSON 的话，也可以给它们各留一个菜单项，连同开头几行常用内容一起新建。

这是 [mariusgm/newfile](https://github.com/mariusgm/newfile) 的简体中文分支。主程序和访达扩展均提供中文界面，新挂载的本地硬盘也能使用右键菜单。App 名称仍是 **NewFile**；启动后常驻菜单栏，不占用程序坞（Dock）。

## 安装到 Apple 芯片 Mac

**系统要求：macOS 13 或更高版本，仅支持 ARM64。** 下载的是可直接安装的 App，无需 Xcode、Homebrew 或安装脚本。

1. 打开 [NewFile.dmg](https://github.com/KamiyaShizumi/newfile/releases/latest/download/NewFile.dmg)，将 **NewFile** 拖入 **Applications（应用程序）**。
2. 从「应用程序」打开 **NewFile**，点击引导窗口里的按钮进入系统设置，启用 **NewFile** 访达扩展。关了窗口也没关系：点菜单栏的 **文件加号** 图标，选 **打开 NewFile**。
3. 在访达的本地文件夹空白处点按右键，选 **新建文本文件**。访达会选中刚建好的 `New Text File.txt`；若已存在同名文件，新文件会命名为 `New Text File 2.txt`。

> **签名说明：** [0.2.7 菜单栏版](https://github.com/KamiyaShizumi/newfile/releases/tag/v0.2.7-zh-hans.1) 使用 Apple Development 证书签名，未经苹果公证。如果系统拦截首次打开，请先核对发布来源及 SHA-256；确认信任后，可在 **系统设置 → 隐私与安全性** 中选择 **仍要打开**。访达扩展在其他 Mac 上的加载情况尚未全面验证。

<details>
<summary>已经装过 NewFile，或找不到扩展开关？</summary>

升级时先退出旧版，替换后从「应用程序」打开 NewFile；不要从已挂载的磁盘映像启动。macOS 27 上，可进入 **系统设置 → 通用 → 登录项与扩展 → 按类别**，点击 **文件提供程序** 旁的 ⓘ 查看 NewFile。

</details>

## 把常用操作放进右键菜单

| 想做什么 | 怎么设置 |
| --- | --- |
| 在当前文件夹写 Markdown | 点菜单栏的文件加号 → **设置…**，勾选 `.md`。在访达里选 **新建 Markdown 文件**，就会得到 `Untitled.md`。 |
| 让新文件自带内容 | 编辑该类型的初始模板。比如给笔记加上 YAML 文档头，或让 JSON 文件直接以一对花括号开头。 |
| 让菜单更清爽 | 只勾选常用类型，拖动调整顺序，或统一收进 **新建文件** 子菜单。菜单名称和默认文件名可以分别修改。 |

**在 iCloud 云盘里找不到右键菜单？** 在访达选 **显示 → 自定义工具栏…**，将 NewFile 按钮拖到工具栏。iCloud 云盘及同步到云盘的「桌面」「文稿」中可以用这个按钮新建文件。在「最近使用」或搜索结果里，请先打开要存放文件的文件夹。

<details>
<summary>查看访达操作演示（上游英文界面）</summary>

![在访达创建文本文件，随后在 NewFile 设置中启用 Markdown，再回到访达创建 Markdown 文件。](.github/assets/demo.gif)

</details>

## 更新、卸载与源码

- **更新此分支：** 到[本仓库的发布页](https://github.com/KamiyaShizumi/newfile/releases)下载新版 DMG。上游的 Homebrew 软件包属于另一发行版本。
- **卸载：** 从菜单栏退出 NewFile，在系统设置中关闭它的访达扩展，再把 `/Applications/NewFile.app` 移到废纸篓。
- **参与开发：** [主程序](App)、[访达扩展](Extension)和[共用的文件类型与设置](Shared)各有独立目录。翻译可查[本地化词条](Localization.md)，自行构建可参考[上游构建与签名说明](setup.md)。

[原项目与作者 MariusGM](https://github.com/mariusgm/newfile) · [支持原作者](https://github.com/sponsors/mariusgm) · [MIT 许可证](LICENSE)，© 2026 Wheel Up Labs。

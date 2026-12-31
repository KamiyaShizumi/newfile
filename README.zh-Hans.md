# NewFile 简体中文使用指南

[英文说明](README.md) | [构建与签名](setup.md)

NewFile 为 macOS 访达添加新建文件菜单和工具栏按钮。默认启用文本文件。你可以在设置中添加文件类型、调整菜单顺序和编辑模板。

## 启用访达扩展

NewFile 启动后常驻菜单栏。点击文件加号图标可打开 NewFile、设置或退出。关闭窗口后可从菜单栏重新打开。

先打开一次 NewFile，再打开系统设置，选择“通用”→“登录项与扩展”。

- macOS 27 中，在“扩展”下选择“按类别”，点击“文件提供程序”旁的 ⓘ，打开 NewFile。
- macOS 26 及更早版本中，在“已添加的扩展”下打开 NewFile。

## 新建文本和 Markdown 文件

在访达文件夹的空白处点按右键，选择“新建文本文件”。访达会选中新文件。默认文件名为 `New Text File.txt`。若已有同名文件，新文件名为 `New Text File 2.txt`，之后依次编号。

打开 NewFile 设置，勾选 `md`，再在访达中选择“新建 Markdown 文件”。默认文件名为 `Untitled.md`。启用子菜单后，文件类型会显示在“新建文件”下。

在选中的文件或文件夹上点按右键时，如果访达能确定当前目录，新文件会在所选项目旁创建。在搜索结果等位置，请先打开目标文件夹。

在 iCloud 云盘中使用工具栏按钮。打开访达窗口，选择“显示”→“自定义工具栏…”，将 NewFile 图标拖到工具栏。

## 自定义文件类型

在设置中选择“添加类型…”，填写扩展名、菜单名称和默认文件名。留空菜单名称会自动生成标签。留空默认文件名会创建隐藏文件，例如 `.env`。

通过“添加…”或“编辑…”配置模板。保存后，模板内容会写入此类型的新文件。用 ⌘F 查找和替换，按 ⌘S 保存。运行新建的 Shell 脚本时，请使用 `sh script.sh`。

新预设的默认菜单名称随界面语言变化。旧版已保存的菜单名称和自定义名称会保留，可以在设置中手动编辑。访达和 NewFile 的语言设置可能不同。

## 从源码构建此分支

此分支基于 [mariusgm/newfile](https://github.com/mariusgm/newfile) 0.2.6（build 9），保留 MIT 许可。使用完整 Xcode 和官方 XcodeGen 2.49.1。构建前在自己的工作副本中设置开发团队和独立的应用标识。将项目配置、两个 entitlements、Shared/SettingsStore.swift 和卸载逻辑中的相关标识同步替换，确保主程序和扩展共用以实际团队 ID 开头的 App Group。使用自己的更新服务前，请关闭上游 Sparkle 更新检查，避免自动替换此分支。

```sh
xcodegen generate
xcodebuild -project NewFile.xcodeproj -scheme NewFileTests -destination 'platform=macOS' test
xcodebuild -project NewFile.xcodeproj -scheme NewFile -configuration Release -destination 'platform=macOS' build
```

在外置卷上首次创建文件时，macOS 可能要求允许访问可移除宗卷。仅在需要时授权。访达扩展会在挂载或卸载本地卷时更新监控范围。

正式安装包使用 /Applications/NewFile.app。解压后运行 `bash install.sh TEAM_ID CERTIFICATE_SHA1`，使用自己的开发团队和 Apple Development 证书。安装前请备份并移走旧版，避免同一标识重复登记。

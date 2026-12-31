# NewFile 本地化词条

主程序、访达扩展和测试共用 Localizable.strings。下表标明实际调用位置。

|位置|英文|简体中文|使用方|参数|
|---|---|---|---|---|
|FinderSync、SettingsStore|Customize…|自定义…|扩展||
|ContentView|Manage in System Settings|在系统设置中管理|主程序||
|TemplateEditorSheet|Find…|查找…|主程序||
|FileTypeRow|filename|文件名|主程序||
|UninstallHelper|This turns off the Finder extension and reveals NewFile in Finder so you can drag it to the Trash. Nothing is deleted automatically.|此操作会关闭访达扩展，并在访达中显示 NewFile。请将 NewFile 拖到废纸篓，系统不会自动删除文件。|主程序||
|ContentView|OPTIONAL|可选|主程序||
|FileTypeRow|Creates %@|将创建：%@|主程序|%@|
|PreferencesView|When off, each enabled type appears directly in the Finder menu.|关闭后，已启用的类型会直接显示在访达菜单中。|主程序||
|FileTypeRow|Edit starter template|编辑初始模板|主程序||
|SeedPresets|New .env|新建 .env 文件|主程序、扩展||
|NewFileApp|NewFile can't reach its shared settings store. This usually means the app needs to be reinstalled. Settings won't sync between the app and the Finder extension until this is fixed.|NewFile 无法访问共享设置，通常需要重新安装。问题解决前，App 和访达扩展无法同步设置。|主程序||
|FileTypeEntry|New .%@|新建 .%@ 文件|主程序、扩展|%@|
|SeedPresets|New JSON|新建 JSON 文件|主程序、扩展||
|FileTypeRow|menu label|菜单名称|主程序||
|UninstallHelper|To finish, drag NewFile to the Trash. NewFile will now quit.|请将 NewFile 拖到废纸篓以完成卸载。NewFile 现在将退出。|主程序||
|ContentView|Open a Finder window → View → Customize Toolbar… → drag the NewFile icon into the toolbar.|打开访达窗口，选择“显示”→“自定义工具栏…”，将 NewFile 图标拖到工具栏。|主程序||
|FileTypeRow|Enter an extension.|请输入扩展名。|主程序||
|FileTypeRow|Add starter template|添加初始模板|主程序||
|FileTypeRow|Delete this custom type|删除此自定义类型|主程序||
|SeedPresets|New Shell Script|新建 Shell 脚本|主程序、扩展||
|TemplateEditorSheet、PreferencesView|Template|模板|主程序||
|FileTypeRow|Creates: %@|将创建：%@|主程序|%@|
|FileTypeRow|Filename for the created file. Blank creates a dotfile.|新文件的名称。留空时会创建以点开头的隐藏文件。|主程序||
|FileTypeRow|File extension (letters, 0-9, . _ -)|扩展名可包含英文字母、数字、点、下划线和连字符|主程序||
|ContentView|Optional step|可选步骤|主程序||
|PreferencesWindowController|NewFile Settings|NewFile 设置|主程序||
|FileTypeRow|Use only A–Z, 0–9, dots, dashes and underscores.|只能使用英文字母、数字、点、连字符和下划线。|主程序||
|TemplateEditorSheet|The type keeps working; new files start empty|此类型仍可使用，新建文件将为空|主程序||
|ContentView|Refresh status|刷新状态|主程序||
|FileTypeRow|Creates %@, a hidden file|将创建隐藏文件：%@|主程序|%@|
|NewFileApp|NewFile is misconfigured|NewFile 配置有误|主程序||
|NewFileApp|Support NewFile…|支持 NewFile…|主程序||
|ContentView|Add a toolbar button|添加工具栏按钮|主程序||
|PreferencesView|Group enabled types in a submenu|将已启用的类型放入子菜单|主程序||
|FileTypeRow|Creates: %@ (hidden file)|将创建：%@（隐藏文件）|主程序|%@|
|FileTypeRow|Show %@ in the Finder menu|在访达菜单中显示“%@”|主程序|%@|
|FileTypeRow|Use at most 16 characters.|最多输入 16 个字符。|主程序||
|UninstallHelper|Continue|继续|主程序||
|UninstallHelper|Uninstall NewFile?|卸载 NewFile？|主程序||
|PreferencesView|Default Filename|默认文件名|主程序||
|ContentView|Customize File Types…|自定义文件类型…|主程序||
|UninstallHelper|Finder extension disabled|已关闭访达扩展|主程序||
|FileTypeRow|ext|扩展名|主程序||
|PreferencesView|Custom Types|自定义类型|主程序||
|FileTypeRow|Until then, this type isn't saved.|修正后才能保存此类型。|主程序||
|FileTypeRow|If a file with this name already exists, the new file gets a number.|如果已有同名文件，新文件名会自动加上编号。|主程序||
|ContentView|Open Login Items & Extensions|打开“登录项与扩展”|主程序||
|ContentView|Add and customize file types|添加和自定义文件类型|主程序||
|NewFileApp|Check for Updates…|检查更新…|主程序||
|TemplateEditorSheet|Find and replace in this template|在此模板中查找和替换|主程序||
|ContentView|System Settings → General → Login Items & Extensions → Extensions → By Category → ⓘ next to File Providers → turn on NewFile.|打开系统设置，依次选择“通用”→“登录项与扩展”→“扩展”→“按类别”。点击“文件提供程序”旁的 ⓘ，打开 NewFile。|主程序||
|TemplateEditorSheet|The contents of every new .%@ file created with this type.|新建的 .%@ 文件都会包含以下内容。|主程序|%@|
|TemplateEditorSheet|Tip: shell scripts usually start with a shebang, e.g. #!/bin/sh|Shell 脚本通常以解释器指令开头，例如 #!/bin/sh|主程序||
|PreferencesView|Checked types appear in the Finder menu|勾选的类型会显示在访达菜单中|主程序||
|FinderSync|Create a new file in this folder|在此文件夹中新建文件|扩展||
|FileTypeRow|Edit…|编辑…|主程序||
|FileTypeRow|Label shown in the Finder menu|访达菜单中显示的名称|主程序||
|SeedPresets|New YAML|新建 YAML 文件|主程序、扩展||
|NewFileApp|OK|好|主程序||
|TemplateEditorSheet|Template for .%@|.%@ 文件模板|主程序|%@|
|FinderSync|New File|新建文件|扩展||
|ContentView|Choose which file types appear when you right-click in a Finder window.|选择要在访达右键菜单中显示的文件类型。|主程序||
|ContentView|Step %ld|第 %ld 步|主程序|%ld|
|SeedPresets|New Rich Text|新建富文本文件|主程序、扩展||
|TemplateEditorSheet|Not valid JSON yet — you can still save.|JSON 格式有误，仍可保存。|主程序||
|FileTypeRow|Until then, Finder keeps using .%@.|修正前，访达仍会使用 .%@。|主程序|%@|
|UninstallHelper|Quit NewFile|退出 NewFile|主程序||
|ContentView|Step %ld, complete|第 %ld 步，已完成|主程序|%ld|
|TemplateEditorSheet|To run a new script, use `sh script.sh`. macOS blocks `./script.sh`. [Learn more](https://github.com/mariusgm/newfile#shell-scripts-macos-blocks-scriptsh)|请使用 `sh script.sh` 运行新脚本。macOS 会阻止直接运行 `./script.sh`。[了解详情](https://github.com/mariusgm/newfile#shell-scripts-macos-blocks-scriptsh)|主程序||
|PreferencesView|+ Add Type…|+ 添加类型…|主程序||
|NewFileApp|Settings…|设置…|主程序||
|SeedPresets|New HTML|新建 HTML 文件|主程序、扩展||
|PreferencesView|Extension|扩展名|主程序||
|ContentView|The missing New File button for macOS.|在 macOS 访达中快速新建文件。|主程序||
|FinderSync|Enable a file type in NewFile…|在 NewFile 中启用文件类型…|扩展||
|SeedPresets|New Text File|新建文本文件|主程序、扩展||
|FileTypeRow|Enter a valid extension first|请先输入有效的扩展名|主程序||
|PreferencesView|Menu Label|菜单名称|主程序||
|ContentView|System Settings → General → Login Items & Extensions → Added Extensions → toggle NewFile Extension.|打开系统设置，依次选择“通用”→“登录项与扩展”→“已添加的扩展”，打开 NewFile 扩展。|主程序||
|TemplateEditorSheet|Remove Template|移除模板|主程序||
|PreferencesView|Done|完成|主程序||
|TemplateEditorSheet|Save Template|保存模板|主程序||
|ContentView|Use the toolbar button in iCloud Drive folders — macOS hides right-click items from other apps there.|在 iCloud 云盘文件夹中，请使用工具栏按钮。macOS 会在这里隐藏其他 App 的右键菜单项。|主程序||
|TemplateEditorSheet|The contents of every new file created with this type.|此类型的新文件都会包含以下内容。|主程序||
|PreferencesView|File Types|文件类型|主程序||
|FileTypeRow|Add…|添加…|主程序||
|SeedPresets|New .gitignore|新建 .gitignore 文件|主程序、扩展||
|TemplateEditorSheet、UninstallHelper|Cancel|取消|主程序||
|UninstallHelper|Also remove my saved file types|同时移除我保存的文件类型|主程序||
|ContentView|Enable the Finder extension|启用访达扩展|主程序||
|ContentView|Working — NewFile has created a file from Finder.|NewFile 已在访达中成功创建文件。|主程序||
|FileTypeRow|Drag to reorder|拖动以调整顺序|主程序||
|FileTypeEntry|New file|新建文件|主程序、扩展||
|UninstallHelper、NewFileApp|Uninstall NewFile…|卸载 NewFile…|主程序||
|SeedPresets|New Markdown|新建 Markdown 文件|主程序、扩展||
|ContentView|Then right-click in any folder → New Text File. The check appears once NewFile creates a file.|在任意文件夹内点按右键，选择“新建文本文件”。创建成功后会显示勾号。|主程序||
|FileTypeRow|Show in the Finder menu|在访达菜单中显示|主程序||
|PreferencesView|Enabled|启用|主程序||
|InfoPlist.strings CFBundleDisplayName|NewFile|NewFile|扩展||
|InfoPlist.strings CFBundleName|NewFile|NewFile|扩展||
|NewFileApp|Open NewFile|打开 NewFile|主程序||

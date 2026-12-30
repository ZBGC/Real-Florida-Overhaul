# Real Florida Overhaul 简体中文安装与使用指南

> 英文原版说明见 [README.md](README.md)，版本更新记录见 [CHANGELOG.md](CHANGELOG.md)。本文只写安装、勾选、中文设置和排错的实操内容，不随每个小版本堆历史更新块，长期使用不过时。

## 1. 这个整合包做了什么

Real Florida Overhaul 是把五个模块打包在一起的 GTA VI 单机真实化整合包：

- **Real South Florida**：迈阿密及南佛州的真实地名、道路名、区域名和地图蓝点图标。地名支持 10 多种语言，游戏设成简体中文时会显示中文地名。
- **Real Miami Signs**：迈阿密真实道路路牌、楼体招牌、商店门面、广告牌、警车涂装、车牌和公交/铁路标识模型与贴图。
- **Real Apps VI / Real iPhone**：手机 18 个自带应用改成真实应用外观和名字（支持自动多语言，含简体中文应用标签），加 iPhone 18 Pro 外观。
- **Real Brands VI**：真实汽车品牌、车型、枪械、服装品牌文字名，82 个 3D 车标和大量服装、鞋帽、饮料贴图。**车辆品牌与车型名从 v3.2.3 起支持简体中文自动翻译**（342 条简中车名词典，由 Coalmeow 贡献）。
- **Real Miami Radio（实验性，默认关闭）**：5 个迈阿密电台，加载时可能导致游戏崩溃，按需开启。

所有功能通过 VISE 加载，**不修改任何 `.rpf` / `.ttpf` 游戏本体文件**，卸载后游戏文件保持原样。

### 哪些地方本来就是中文，哪些地方还是英文

- **游戏设简体中文后自动中文**：地图上的地名、手机应用图标下方的应用名、车辆品牌和车型的文字名。
- **保持英文的真实型号代号**：`911`、`Macan`、`Urus`、`Taycan` 等在保时捷或兰博基尼官方物料里本来就写英文的型号保留原文；品牌前缀照翻（例如 `保时捷 911 (992)`、`兰博基尼 Urus`）。
- **贴图或 3D 模型里画死的英文不属于文字翻译**：金属车标上的立体字母、路牌上的英文街道名贴图、Randy 手机相册里的 18 张车卡图片、WANTED 白板上的 22 个名字、衣服上的英文印花，这些要改得重做美术资源，不在文字 i18n 范围内。

## 2. 安装前的硬性要求（先看这几条，能避开 90% 的问题）

1. **游戏版本**：GTA VI **build 1.0.2.1**，仅限离线剧情模式使用。
2. **VISE 版本**：**必须 VISE 1.2.1 或更新版本**。低于 1.2.1 会出现远景楼体变黑、路牌和车标发白；VISE 1.0.0 以下最多只能加载 1,024 MB 贴图。目录里应有 `vise_core.dll`、`plugins\vise-luau.asi`、`plugins\vise-textures.asi`、`plugins\vise-vfs.asi`。支持 **VODKA、Tequila、larp（LarpMoreBetter）或 VIctory** 启动器，**不支持 ViceHook**。
3. **Native 模式需要 VISE 1.2.2 或更新版本**：如果你的启动器既能跑 Classic 又能跑 Native，更旧的 VISE 在 Native 模式下加载不了新路牌模型和车标（文字名可以生效）。请先升级 VISE，或在启动器里选 **Classic（经典）** 模式。
4. **先删掉旧的冲突 .asi**：如果启动器目录里存在 `mods\RealPlaces_BySFXenzo.asi` 或 `mods\RealBrands_BySFXenzo.asi`，先手动删掉再装，它们和本包功能重叠并会导致游戏崩溃。
5. **解压位置和盘符**：
   - 必须先把 zip **完整解压到一个普通文件夹**，不能直接双击压缩包里的 `Install.bat`（找不到 `installer\setup.json`）。
   - **不要放在 `G:` 盘**。GTA VI 会保留占用 `G:` 盘符，装在 G 盘会导致车标、路牌和鞋子无法加载，换到 `C:`、`D:` 等其他盘。
   - 路径尽量短，例如 `C:\RealFlorida`；路径过长安装器会报 `PathTooLong` 错误。
6. **先关游戏再安装**：游戏或启动器正在运行时，安装器会拒绝写入并提示关闭游戏。
7. **贴图池上限提醒**：本包贴图总量超过 VISE 默认的 2,048 MB 贴图池时，游戏可能加载不全贴图或提示超上限，见下文第 5 节的处理办法。

## 3. 安装、更新与卸载

1. 在 [Releases 发布页](https://github.com/ZBGC/Real-Florida-Overhaul/releases) 下载最新 zip 并**完整解压**到普通文件夹：推荐完整版（如 `Real-Florida-Overhaul-v3.2.4.zip`）；硬盘或显存/贴图预算紧张也可以选名字带 `-Lite` 的轻量版（如 `Real-Florida-Overhaul-Lite-v3.2.4.zip`），它保留哪些内容、舍弃顺序见 [docs/LITE.md](https://github.com/ZBGC/Real-Florida-Overhaul/blob/main/docs/LITE.md)。
2. 双击 **`Install.bat`**，会弹出图形安装窗口（WPF 窗口，无需管理员权限即可安装到你有写权限的目录；权限不足时右键以管理员身份运行）。
   - 如果窗口因系统环境原因打不开，安装器会自动退回黑色命令行窗口继续。
   - 安装器会尝试自动寻找装了 `vise_core.dll` 的启动器目录；找不到时让你手动选。选目录时选到包含 `vise_core.dll` 的那一层（如果 `vise_core.dll` 在 `bin` 子目录里，选 `bin` 或上层目录都能识别）。
3. 第一次安装点 **`Install`**，以后出新版解压新版 zip 后点 **`Update`**，卸载点 **`Uninstall`**。更新时之前取消勾选的组件会被记住，不用每次重选。
4. 装完关掉窗口，直接用你平时的启动器（Classic 模式）启动游戏。首次启动前安装器已经把全部贴图预热读了一遍，用来减少 Windows 首次扫描导致的进游戏黑贴图。

### 安装窗口语言与 `Language` 下拉框

- 如果你的安装包窗口顶部带有 **`Language` / `语言`** 下拉框（双语安装器版本），三个选项含义如下：

| 下拉框选项 | 安装窗口界面语言 | 车名语言（写入 `user_real_brands_vi.luau` 的 `language`） |
| --- | --- | --- |
| `Auto (跟随系统 / Follow system)` | 中文简体系统显示中文窗口，其他系统显示英文窗口 | `auto`（跟随 GTA VI 游戏语言，游戏简中就显示简中车名） |
| `English` | 英文 | `en`（即使游戏是中文，车名也保留英文真实品牌型号） |
| `简体中文 (Simplified Chinese)` | 简体中文 | `zh`（强制显示简中车名） |

  下拉框选好后**点击 Install 或 Update 时**才会真正写入车名配置文件和保存选择；只是把下拉框拨过去还没点安装，磁盘上的车名配置不会变。
- 如果你的安装窗口还是纯英文（官方原版窗口），对照下面几张表点按钮即可，功能完全一样。

### 窗口按钮、链接与复选框对照

| 英文原文 | 中文意思与用途 |
| --- | --- |
| `Install` | 安装（白色高亮按钮表示当前最该点的操作） |
| `Update` | 更新到当前压缩包版本，保留之前的勾选记忆 |
| `Uninstall` | 卸载本整合包，弹出确认框选 `Yes` 执行 |
| `Change` | 手动更换启动器（VISE）所在文件夹 |
| `Choose the folder` | 尚未找到 VISE 时的“选择文件夹”按钮 |
| `Customize parts`（带 `▸` 或 `▾` 箭头） | 展开 / 收起“自定义组件”面板（▸ 当前收起，▾ 已展开） |
| `Customize parts (N custom)` | 自定义组件（当前有 N 项与默认不同，含取消勾选的组件数和跳车名开关；右侧同样带 ▸/▾ 箭头） |
| `Skip vehicle make/model names (keep gun & clothing names — for use with another car pack)` | 跳过车辆品牌/车型名替换（保留枪名和服装名，用于搭配其他车包）——**务必看第 4 节的区别说明** |
| `Getting ready` | 准备中 |
| `Checking the download` | 正在检查压缩包解压后的文件数量与字节数是否完整（任何文件缺失都不会动你现有文件） |
| `Removing old files` | 正在清理旧版本遗留文件和本次取消勾选的组件文件 |
| `Copying` | 正在复制新文件（已存在且未变化的文件自动跳过，所以更新很快） |
| `Settings` | 正在写入 `vise.ini` 容量、`data\ttdb` 链接、用户配置与偏好记录 |
| `Getting the pictures ready` | 正在预读取全部 `.dgtex` 贴图（首次进游戏前加速） |
| `Removing` | 正在卸载文件 |
| `Done` / `Done. Start the game to see everything.` | 完成，启动游戏即可看到全部效果 |

### 窗口状态提示语对照

| 英文原文（X 为版本号） | 中文含义 |
| --- | --- |
| `VISE was not found on this PC.` | 未在这台电脑上找到 VISE，请点 `Change` 指定含 `vise_core.dll` 的文件夹 |
| `Not installed yet.` | 尚未安装，点 `Install` 安装 |
| `Already installed. This is version X.` | 已安装，但未记录版本号（旧版安装痕迹），当前安装包版本为 X |
| `Version X is installed.` | 已安装的版本与当前安装包版本一致（X），仍可点 `Update` 重刷或 `Uninstall` 卸载 |
| `Version X is installed. This is version Y.` | 当前已装 X 版，此安装包是较旧的 Y 版，需要刷新安装才点 `Update` |
| `Version X is installed, which is newer than this one.` | 已安装的 X 版比这个安装包的版本还新，说明你可能拿错旧压缩包了 |
| `GTA VI is running. Close the game first.` | 游戏正在运行，请先退出游戏再操作 |
| `That folder has no vise_core.dll.` | 你选的文件夹里没有 `vise_core.dll`，换到正确的启动器/VISE 目录 |
| `It could not be installed.` / `It could not be removed completely.` | 安装失败 / 未能完全卸载，具体原因看下方的错误文字 |

## 4. 自定义组件怎么选（13 个组件中文对照）

点开 `Customize parts` 后会看到两列复选框。逻辑判断只看组件 `id`，勾选框后面括号里的 MB 是该组件大约占用的贴图/文件体积：

| 组件 `id` | 英文选项原文（英文窗口对照） | 中文名 | 大致体积 | 什么时候取消勾选 |
| --- | --- | --- | --- | --- |
| `map` | Places, map and city logos | **地名、地图与城市标志** | 45 MB | 真实地名、地图蓝点与场地徽标（Ocean Drive、硬石体育场、MIA 机场等）。只想要路牌和车标、不在乎地图改名时可取消。 |
| `roads` | Road and city signs | **道路与城市路牌** | 159 MB | 近处道路路牌模型与贴图（2,000+ 个模型）。不需要真实路牌可取消。 |
| `stores` | Stores, food, banks and gas | **商店、餐饮、银行与加油站** | 1523 MB | 门店招牌与墙面贴图（麦当劳、星巴克、Walgreens、Shell、银行品牌等），体积最大的组件。磁盘紧张或贴图池报警时可优先取消。 |
| `far` | Real signs from far away | **远景路牌（远距离可见）** | 1396 MB | 远处也能看到的真实路牌模型（体积第二大的组件）。贴图总量超过 VISE 上限时，取消它通常比砍掉近处路牌更划算。 |
| `billboards` | Billboards | **广告牌** | 98 MB | 公路广告牌与公交站海报（89 个文件组）。 |
| `transit` | Brightline and Metrorail | **Brightline 高铁与地铁** | 29 MB | 迈阿密地铁 Metrorail、Metromover、MIA Mover 车内标识与线路图。 |
| `police` | Police and fire | **警察与消防标识** | 87 MB | 警车涂装、警局徽章、制服臂章与救护车贴图。 |
| `trucks` | Trucks and license plates | **卡车与车牌** | 81 MB | 真实卡车品牌与佛罗里达车牌贴图。 |
| `cars` | Car badges | **汽车车标** | 843 MB | 真车 3D 金属徽标与雪佛兰仪表盘替换（体积第三大的组件）。只用真实文字车名、不要 3D 车标时可取消。 |
| `clothes` | Clothes, shoes, drinks and snacks | **服装、鞋子、饮料与零食** | 455 MB | Nike、Adidas、球衣、热狗、饮料瓶身与零食包装等贴图。 |
| `names` | Car, gun and clothing names | **车辆、武器与服装名称** | 4 MB | 车辆品牌/车型名（含简中自动翻译）、枪械名与服装品牌名的文字替换。体积很小（4 MB），想要真实车名务必保留勾选。 |
| `iphone` | iPhone 18 Pro | **iPhone 18 Pro** | 3 MB | 手机外观与屏幕相关模型贴图（iPhone 18 Pro 外观）。 |
| `phone` | Phone apps | **手机应用** | 11 MB | 手机自带应用改名为真实应用（Uber、Cash App、WhatsApp、Instagram、地图、相册等），支持随游戏语言自动切换中文标签。 |

### 最容易搞混的地方：`Skip vehicle make/model names` 不等于“英文车名”

很多国内玩家想把简中车名换回英文时，会去勾 `Skip vehicle make/model names`。这两个功能根本不是一回事：

- **勾上 `Skip vehicle make/model names`（或命令行加 `-SkipVehicleNames`）**：安装器会写一个 `scripts\lib\user_real_brands_vi.luau`，把 RFO 的 5 类车辆名称分类（`car_makes`、`car_models_iconic`、`car_models_expanded`、`vehicle_names`、`vehicle_info_names`）**全部关闭**。结果是 RFO 完全不碰车名，车名退回 **GTA 原生的虚构品牌车名**（给其他车包让位）。**真车品牌名和咱们做的简中车名都不会出现！** 枪械名和服装品牌名不受影响，继续生效。
- **想要“真车品牌/车型 + 英文型号”（游戏是中文但想看英文真车名）**：**不要勾** `Skip vehicle make/model names`，而是把 `Config.language` 设成 `"en"`（见下一节）。
- **想关掉这个“跳过车名”**：光在命令行不带 `-SkipVehicleNames` 再跑一次不会关掉它，因为安装器会记住上次选择（存在启动器目录的 `real-florida-prefs.json` 里）。要取消必须打开安装窗口 → `Customize parts` → 取消勾选 `Skip vehicle make/model names` → 点 `Update`；或者在命令行执行 `.\Install.bat -Text -SkipVehicleNames:$false`（注意必须带 `-Text` 走命令行模式，且把开关写成 `$false` 才会覆盖掉记忆里存下的 `true`）。

### 简中车名的配置与生效细节

- 配置文件位置：`启动器目录\scripts\lib\user_real_brands_vi.luau`（没有的话就新建一个，内容为 `return { language = "auto" }`）。可选项：
  - `language = "auto"`（默认）：跟随 GTA VI 当前语言，游戏是简体中文就显示中文车名，其他语言显示英文。
  - `language = "zh"`：不管游戏语言是什么，强制显示简中车名。
  - `language = "en"`：不管游戏语言是什么，强制显示英文真实车名。
- **改完设置要重启游戏**：脚本的当前语言只在启动后的第一轮 tick 检测一次（读 `LOCALIZATION::GET_CURRENT_LANGUAGE` 和 `Config.language`），游戏内切换语言或改完 `luau` 后不重进游戏不会刷新已写入的车名。
- **为什么有的车没翻成纯中文**：官方口径是“品牌用中文名 + 有通行中文名的车型用中文名 + 纯字母数字代号保留英文”。所以会看到 `丰田 凯美瑞`、`福特 野马`、`本田 雅阁`、`保时捷 911 (992)`、`兰博基尼 Urus`。直升机、飞机、船只、高尔夫球车以及车主定制的个人改装名称也保留英文。
- **和别的车包共存**：如果你还装了专门的车名/车包整合包，勾上 `Skip vehicle make/model names` 可以避免两边互相抢车名。
- **手改过的配置文件不会被安装器覆盖**：只要 `user_real_brands_vi.luau` 第一行不是安装器的自动标记（`-- Auto-generated by Real Florida Installer (delete or edit freely)`），安装器会原样保留你的文件，并在装完后的黄色提示里告诉你需要手动改 `language`。

## 5. 常见黄色提示（NOTE）与报错原文对照

安装结束后窗口下方（或命令行黄色字）出现的英文提示，以及常见报错的中文处理办法如下（表中 `…` 代表随机器变化的数字、盘符、版本号或系统报错文字）。`install-log.txt` 里会保留英文原文，方便直接发给作者反馈。

| 英文提示原文或格式 | 中文意思与解决办法 |
| --- | --- |
| `Your VISE is …. Versions before 1.2.1 can leave far buildings black and signs and car badges white. Update VISE.`（实际显示如 `Your VISE is 1.0.4. ...`） | 你的 VISE 低于 1.2.1。升级 VISE 到 1.2.1 以上，否则远景楼发黑、路牌和车标发白。 |
| `VISE is missing plugins\vise-vfs.asi, so the new signs, buildings and car badges will not show. Update VISE.` | 缺少 `plugins\vise-vfs.asi`，新模型路牌、建筑和车标不会显示，更新完整版 VISE。 |
| `VISE is missing plugins\vise-textures.asi, so the new pictures will not show. Update VISE.` | 缺少 `plugins\vise-textures.asi`，新贴图不会显示，更新完整版 VISE。 |
| `VISE is missing plugins\vise-luau.asi, so the real names will not show. Update VISE.` | 缺少 `plugins\vise-luau.asi`，真实文字名称不会显示，更新完整版 VISE。 |
| `All your mods together have … MB of pictures, exceeding VISE's … MB texture pool limit. Update to VISE 1.0.0+ or uncheck parts in Customize.` | 所有模组贴图总量超过 VISE 贴图池上限（1,024 或 2,048 MB）。先升级 VISE 到最新版；仍超限就点 `Customize parts` 取消勾选 `far`（1,396 MB）或 `stores`（1,523 MB）等大体积贴图组。 |
| `The old mod mods\….asi is still there and can crash the game. Remove it.`（例如文件名为 `RealPlaces_BySFXenzo.asi` 或 `RealBrands_BySFXenzo.asi`） | 旧版 SFXenzo 的 `.asi` 还在 `mods` 目录里，有崩溃风险。去启动器目录 `mods\` 下手动删掉提示的那个 `.asi` 文件。 |
| `This version of LARP starts from its main folder and does not look into bin, so the game cannot see VISE or this mod there. …` | 新版 LARP 从主目录启动、不读取 `bin` 里的模组，而你的 LARP 把 VISE 装进了 `bin`。按提示里的目录路径把 VISE 装到上一层主目录，再重跑 `Install.bat`。 |
| `Your launcher can also run the game as Native. New signs and car badges only load there with VISE 1.2.2 or newer. Update VISE, or start the Classic version.` | 提醒 Native 模式限制：把 VISE 升级到 1.2.2 或更新版本，或用启动器的 **Classic** 模式启动。 |
| `Your launcher is on drive G:. GTA VI keeps that drive letter for itself, so car badges, signs and shoes cannot load from there. Move the launcher folder to another drive, for example C: or D:.` | 装在 `G:` 盘了。把启动器目录整体挪到 `C:` 或 `D:` 盘重新装。 |
| `The game folder was not found. If the pictures do not show, run this again and choose it.` | 没找到游戏本体目录（`data\ttdb` 所在处），导致贴图目录联接没建上。重开安装器按提示选一下含 `data\ttdb` 的 GTA VI 目录。 |
| `Your part choices were saved and will be remembered automatically on future updates.` | 正常提示：你的勾选已记忆，下次更新不用重选。 |
| `Real Miami Radio is on. It is experimental: if the game crashes while loading, run Install.bat again to turn it off.` | 已开启实验性电台。进游戏若加载崩溃，按第 6 节的方法关掉电台。 |
| `Real Miami Radio was turned off, because it can crash the game while loading. Your music files are untouched.` | 正常提示：这次运行把之前开着的实验性电台关掉了，音乐文件保留。 |
| `Your own radio songs are still in …` | 提示你手动放进电台文件夹的音乐文件还在，卸载不会删它们。 |
| `Your custom scripts/lib/user_real_brands_vi.luau was kept, so the car name language was not set automatically. Set language = "en" inside it, or delete it and install again.`（引号内为你选的语言；双语安装器版本） | 检测到你手改过的自定义车名配置，安装器不敢覆盖，所以没自动写入 `Config.language`。按提示手动在文件里写 `language = "zh"` 或 `"en"`。官方原版安装器不弹这条黄条，只在日志里写下面那条。 |
| 日志中的 `Kept your existing custom scripts/lib/user_real_brands_vi.luau untouched` | 官方原版对你的自定义 `user_real_brands_vi.luau` 保持原样未动的记录。 |
| `GTA VI is running. Close the game first, then try again.`（红色报错；若文件夹被占用也可能提示这个） | 游戏或启动器还在运行，退出游戏后重新点 Install。 |
| `The download is not complete: '…' has … of … files. Extract the whole zip again, or download it again.` | 压缩包没解压完整或下载残缺（文件数或字节数对不上 `setup.json`）。重新下载 zip 并完整解压到一个新文件夹。 |
| `Not enough space on drive … This needs … GB more.` | 目标盘剩余空间不足（安装器额外预留 200 MB 缓冲），清理磁盘空间后再装。 |
| `The drive is full. Free some space, then press Install again.` | 磁盘满了，清理空间后点 Install。 |
| `Windows does not allow writing here: … Close the game and its launcher, then try again. If it still fails, right-click Install.bat and choose 'Run as administrator'.` | Windows 权限不足（常见于装在 `C:\Program Files` 等受保护目录）。右键 `Install.bat` 选择“以管理员身份运行”。 |
| `A file is still in use: … Close the game and its launcher, then press Install again.` | 有文件正被游戏、启动器或杀毒软件占用。关掉游戏和启动器后点 Install 重试。 |
| `This file did not arrive complete: …` | 复制到目标目录后文件字节数与预期不符（常见于杀毒软件实时扫描干扰或磁盘写入异常）。重新点 Install 再试；反复失败把解压目录和启动器目录加入杀软白名单。 |
| `This file is missing after copying: …. Your virus scanner may have blocked it.` | 复制后文件不见了，多半被杀毒软件隔离了。去杀软隔离区恢复并把模组目录加入白名单后重装。 |
| `The folder of the installer has a very long path. Extract the zip into a short one, such as C:\RealFlorida, and start Install.bat there.` | 解压路径太深，移到 `C:\RealFlorida` 这类短路径再运行 `Install.bat`。 |
| `Stopped before the end. The mod is only half installed until you run the installer again.` | 安装中途被取消。模组目前只装了一半，重新完整跑一次安装器到完成即可。 |

## 6. 命令行用法

不想用图形窗口，或在解压目录打开 PowerShell / 终端时，可以直接用参数。不带 `-Text` 的纯双击方式才会弹窗；带上 `-Text` 或下列任一参数（`-Lang` 除外）都会走命令行流程：

```powershell
# 纯命令行安装/更新（自动检测启动器目录，找不到会问你）
.\Install.bat -Text

# 指定启动器目录直接安装（目录是含 vise_core.dll 的那一层）
.\Install.bat -Text -RunnerDir "C:\Games\VODKA"

# 卸载
.\Install.bat -Uninstall

# 跳过指定组件（组件 id 用逗号分隔）
.\Install.bat -SkipParts cars,far

# 开启实验性迈阿密电台（有加载崩溃风险）
.\Install.bat -IncludeRadio
```

- 如果安装包包含双语安装器更新，还可以加 `-Lang zh`（中文窗口/中文输出 + 强制简中车名）、`-Lang en`（英文窗口 + 强制英文真车名）或 `-Lang auto`（恢复自动跟随）。例如 `Install.bat -Lang zh` 会直接打开中文安装窗口；`Install.bat -Lang zh -Text` 走中文命令行安装。
- **关闭电台的方法**：电台是“开启时才装、普通更新时自动停用”的逻辑。跑过一次 `-IncludeRadio` 之后，只要正常双击 `Install.bat` 点一次 `Install` 或 `Update`（不带 `-IncludeRadio`），安装器就会把电台主脚本移到 `scripts\.disabled\` 停用，你自己添加的音乐文件不会删。
- **记忆范围**：安装器写进 `real-florida-prefs.json` 的只有取消勾选的组件（`disabled_parts`）和跳车名开关（`skip_vehicle_names`）（双语安装器还会记 `language`）。电台不记忆开启状态，每次想开都得带 `-IncludeRadio`。

## 7. 配置文件、记忆文件与日志都在哪

- 启动器 / VISE 目录下：
  - `real-florida-prefs.json`：记录你取消勾选的组件（`disabled_parts`）、是否跳过车名（`skip_vehicle_names`）以及语言选择（`language`，非 `auto` 时写入）。
  - `real-florida-setup.json`：记录当前安装的整合包版本号，窗口靠它判断显示 Install 还是 Update。
  - `vise.ini`：安装器只在 `[vise]` 节里把 `text_label_max_overrides` 提到至少 4,096、`text_label_store_kib` 提到至少 2,048，其他行原样不动。
  - `scripts\lib\user_real_brands_vi.luau`：车名覆盖配置（见第 4 节）。
  - `data\ttdb`：如果 VISE 目录旁边找不到游戏的 `data\ttdb`，安装器会建立指向游戏目录的目录联接（Junction），方便贴图读取。
- 解压包目录下：`install-log.txt`，记录本次安装每一步和错误详情（英文）。向作者提 Issue 时请附上它，并在 `https://github.com/ZBGC/Real-Florida-Overhaul/issues` 用英文描述现象（可直接粘贴报错英文原文），作者看英文反馈最快。

## 8. 卸载与独立模块仓库

- **卸载**：双击 `Install.bat` → 点 `Uninstall` → 确认。它只删除自己登记的 `mods` 和 `scripts` 下的模组文件，绝不动 GTA VI 游戏本体文件，删完就是 100% 原版游戏。你手动改过的自定义配置（如非安装器生成的 `user_real_brands_vi.luau`）和自加的歌曲会保留；安装器保存的勾选记忆、跳车名开关和语言偏好在卸载后都会重置为默认状态（语言回到 `auto`）。
- 只想装其中一个模块？五个模块也有独立仓库（和整合包二选一，别重复装）：
  - [Real-South-Florida](https://github.com/ZBGC/Real-South-Florida)：地名、地图蓝点
  - [Real-Miami-Signage](https://github.com/ZBGC/Real-Miami-Signage)：路牌、招牌、警车、广告牌
  - [Real-Apps-VI](https://github.com/ZBGC/Real-Apps-VI)：手机应用改名与多语言
  - [Real-iPhone](https://github.com/ZBGC/Real-iPhone)：iPhone 外观
  - [Real-Brands-VI](https://github.com/ZBGC/Real-Brands-VI)：车名/枪名/服装名、3D 车标与品牌贴图

## 9. 协议与版权

脚本与原创美术采用 MIT License（见 [LICENSE](LICENSE)）。替换用的路牌、车标等模型与贴图源自游戏自身文件或基于其格式修改，部分权利归 Rockstar Games 所有；真实品牌与机构名称归各自所有者。本项目为粉丝自制、非商业作品，仅供离线单机游玩使用。

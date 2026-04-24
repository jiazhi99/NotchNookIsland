# NotchNookIsland

一个为 MacBook 刘海屏设计的灵动岛风格应用，提供媒体播放控制和菜单栏映射功能。

## 项目结构

```
NotchNookIsland/
├── NotchNookIsland.xcodeproj/          # Xcode 项目文件
├── NotchNookIsland/
│   ├── NotchNookIslandApp.swift        # 主应用入口，包含菜单栏图标
│   ├── Models/                         # 数据模型层
│   │   └── MediaModels.swift           # 媒体、菜单栏、配置模型
│   ├── ViewModels/                     # 视图模型层 (MVVM)
│   │   └── IslandViewModels.swift      # 各视图的 ViewModel
│   ├── Views/                          # 视图层 (SwiftUI)
│   │   ├── ContentView.swift           # 主视图（包含折叠/展开状态）
│   │   ├── MediaPlayerView.swift       # 媒体播放器视图
│   │   └── MenuBarIconsView.swift      # 菜单栏图标视图
│   ├── Controllers/                    # 控制器层
│   │   └── FloatingPanelController.swift # 浮动面板控制器
│   ├── Utils/                          # 工具类（预留）
│   ├── NotchNookIsland.entitlements    # 应用权限
│   └── Assets.xcassets/                # 资源文件
├── Demand.md                           # 需求文档
└── REFACTORING.md                      # 重构说明文档
```

## 功能

### 当前实现（M0 里程碑）
- ✅ 常驻浮层位于刘海下层，和状态栏重叠
- ✅ 固定位置，不可移动
- ✅ 灵动岛尺寸：长 292px, 高 38px
- ✅ 鼠标悬停触发展开（悬停超过 0.15 秒）
- ✅ 鼠标离开触发折叠
- ✅ 整体扩大的展开/折叠动画，确保内容展示全面
- ✅ 左侧：实时状态卡片区（媒体播放器）
  - 显示专辑封面（紫色渐变背景）
  - 显示完整歌曲信息（标题、艺术家、专辑、详细信息）
  - 播放/暂停控制
  - 上一首/下一首切换
- ✅ 右侧：菜单栏映射区
  - WiFi、蓝牙、电池、音量、亮度图标
  - 快捷操作按钮（设置、托盘）
- ✅ 折叠态显示
  - 左侧：专辑封面（紫色渐变背景 + 歌曲标题和艺术家）
  - 右侧：三个竖点（非播放时）或律动图（播放时）
- ✅ 律动动画：只在播放器播放时动态显示
- ✅ 纯黑色背景设计，无边框效果
- ✅ 菜单栏入口（NotchNook 图标）
  - 显示/隐藏面板
  - 退出应用

## 如何构建和运行

1. 使用 Xcode 打开 `NotchNookIsland.xcodeproj`
2. 选择目标设备（My Mac）
3. 点击运行按钮（或按 Cmd+R）

## 技术栈

- Swift 5.0+
- SwiftUI
- AppKit（NSPanel 用于浮动窗口）
- macOS 13.0+

## 设计特点

- **刘海屏适配**：位于刘海下层，和状态栏重叠，完美融入 macOS 界面
- **现代深色界面**：采用黑色渐变背景，符合现代 macOS 设计风格
- **流畅动画**：从中心出发的展开/折叠动画，提升用户体验
- **智能交互**：鼠标悬停触发展开，离开触发折叠
- **响应式布局**：根据展开/折叠状态调整显示内容

## 架构说明

本项目采用 **MVVM (Model-View-ViewModel)** 架构模式：

- **Models**: 定义数据结构（媒体轨道、播放器状态、配置等）
- **Views**: 纯 SwiftUI 视图，无业务逻辑
- **ViewModels**: 管理视图状态和业务逻辑
- **Controllers**: 处理系统级窗口管理和事件

详细的重构说明请查看 [REFACTORING.md](REFACTORING.md)

## 未来计划

### M1 里程碑
- [ ] 接入真实媒体信息（Apple Music/Spotify）
- [ ] 更多状态源（视频会议、下载等）
- [ ] 全局快捷键支持

### M2 里程碑
- [ ] 更强大的菜单栏映射功能
- [ ] 主题和动效优化
- [ ] 多屏适配

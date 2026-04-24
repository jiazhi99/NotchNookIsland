# NotchNookIsland 重构说明

## 重构概述

本次重构将代码按照 MVC/MVVM 架构模式进行了重新组织，提高了代码的可维护性、可读性和可扩展性。

## 新的项目结构

```
NotchNookIsland/
├── NotchNookIsland.xcodeproj/          # Xcode 项目文件
├── NotchNookIsland/
│   ├── NotchNookIslandApp.swift        # 主应用入口
│   ├── Models/                         # 数据模型层
│   │   └── MediaModels.swift           # 媒体、菜单栏、配置模型
│   ├── ViewModels/                     # 视图模型层
│   │   └── IslandViewModels.swift      # 各视图的 ViewModel
│   ├── Views/                          # 视图层
│   │   ├── ContentView.swift           # 主内容视图
│   │   ├── MediaPlayerView.swift       # 媒体播放器视图
│   │   └── MenuBarIconsView.swift      # 菜单栏图标视图
│   ├── Controllers/                    # 控制器层
│   │   └── FloatingPanelController.swift # 浮动面板控制器
│   ├── Utils/                          # 工具类（预留）
│   ├── NotchNookIsland.entitlements    # 应用权限
│   └── Assets.xcassets/                # 资源文件
└── Demand.md                           # 需求文档
```

## 主要改进

### 1. 分层架构

- **Models 层**: 定义了清晰的数据模型
  - `MediaTrack`: 媒体轨道信息
  - `PlaybackState`: 播放器状态枚举
  - `MediaPlayerState`: 媒体播放器数据
  - `MenuBarItem`: 菜单栏图标项
  - `IslandConfiguration`: 岛的状态配置（集中管理尺寸、动画、位置等常量）

- **ViewModels 层**: 实现了 MVVM 模式
  - `MediaPlayerViewModel`: 管理媒体播放状态和逻辑
  - `IslandPanelViewModel`: 管理面板展开/折叠状态和动画
  - `MenuBarIconsViewModel`: 管理菜单栏图标状态和交互

- **Views 层**: 纯 SwiftUI 视图
  - `ContentView`: 主容器视图
  - `MediaPlayerView`: 媒体播放器视图
  - `MenuBarIconsView`: 菜单栏图标视图
  - 所有视图都是无状态的，通过 ViewModel 驱动

- **Controllers 层**: 处理窗口和系统级逻辑
  - `FloatingPanelController`: 管理 NSPanel 窗口
  - `ClickThroughHostingView`: 鼠标事件穿透处理

### 2. 代码优化

#### 配置集中化
```swift
struct IslandConfiguration {
    static let compactWidth: CGFloat = 290
    static let compactHeight: CGFloat = 50
    static let expandedWidth: CGFloat = 524
    static let expandedHeight: CGFloat = 158
    static let hoverDelay: Double = 0.15
    // ... 更多配置
}
```

#### 组件化
- `StatusIconButton`: 状态图标按钮组件
- `QuickActionButton`: 快捷操作按钮组件
- `VolumePopoverView`: 音量 Popover 视图
- `BrightnessPopoverView`: 亮度 Popover 视图

#### 动画状态管理
使用专门的状态标志避免动画冲突：
```swift
@Published private(set) var isAnimating = false
```

### 3. 可测试性提升

- ViewModel 可以独立进行单元测试
- 视图可以通过 Preview 进行预览测试
- 模型是纯数据结构，易于测试

### 4. 可扩展性

- 新增功能只需在对应层添加代码
- 支持轻松替换数据源（如接入真实媒体 API）
- 配置集中管理，便于调整参数

## 使用方式

### 添加新的状态卡片

1. 在 `Models/MediaModels.swift` 中定义新的状态模型
2. 在 `ViewModels/IslandViewModels.swift` 中创建对应的 ViewModel
3. 在 `Views/` 中创建新的视图组件
4. 在 `ContentView` 中集成新组件

### 修改配置参数

直接在 `IslandConfiguration` 结构体中修改：
```swift
struct IslandConfiguration {
    static let hoverDelay: Double = 0.2  // 修改悬停延迟
    static let cornerRadius: CGFloat = 16 // 修改圆角
}
```

## 技术栈

- Swift 5.0+
- SwiftUI (视图层)
- AppKit (窗口控制)
- Combine (响应式编程)
- macOS 13.0+

## 下一步计划

1. **M1 里程碑**: 接入真实媒体信息
   - 在 `ViewModels/` 中创建 `SystemMediaViewModel`
   - 使用 `MPNowPlayingInfoCenter` 或 AppleScript 获取系统播放信息

2. **M2 里程碑**: 增强菜单栏映射
   - 实现真实的系统控制（音量、亮度等）
   - 添加更多快捷操作

3. **性能优化**
   - 添加图片缓存机制
   - 优化动画性能

## 注意事项

- 所有视图文件都添加了 `#Preview` 以便快速预览
- ViewModel 使用了 `@StateObject` 确保生命周期正确
- 控制器层保留了原有的窗口管理逻辑，确保兼容性

import SwiftUI
import AppKit

/// 可点击穿透的 NSHostingView 子类
class ClickThroughHostingView<V>: NSHostingView<V> where V: View {
    weak var panel: NSPanel?
    
    override func hitTest(_ point: NSPoint) -> NSView? {
        let view = super.hitTest(point)
        if view == self {
            // 如果点击的是 hosting view 本身，检查该点是否在实际内容上
            panel?.ignoresMouseEvents = true
            return nil
        }
        panel?.ignoresMouseEvents = false
        return view
    }
    
    override func mouseEntered(with event: NSEvent) {
        super.mouseEntered(with: event)
        panel?.ignoresMouseEvents = false
    }
    
    override func mouseExited(with event: NSEvent) {
        super.mouseExited(with: event)
        panel?.ignoresMouseEvents = true
    }
}

/// 浮动面板根视图
struct FloatingPanelRootView: View {
    var body: some View {
        ContentView()
    }
}

/// 浮动面板控制器
class FloatingPanelController: NSObject {
    private var window: NSPanel?
    private var isPanelVisible = true
    
    override init() {
        super.init()
        setupWindow()
    }
    
    // MARK: - 系统版本检测
    
    private func getmacOSVersion() -> (major: Int, minor: Int) {
        let osVersion = ProcessInfo.processInfo.operatingSystemVersion
        return (osVersion.majorVersion, osVersion.minorVersion)
    }
    
    private func ismacOS13OrLater() -> Bool {
        let (major, _) = getmacOSVersion()
        return major >= 13
    }
    
    private func ismacOS26OrLater() -> Bool {
        let (major, _) = getmacOSVersion()
        return major >= 26
    }
    
    // MARK: - 窗口设置
    
    private func setupWindow() {
        let contentView = FloatingPanelRootView()
        let hostingView = ClickThroughHostingView(rootView: contentView)
        hostingView.wantsLayer = true
        
        guard let mainScreen = NSScreen.main else { return }
        let screenFrame = mainScreen.visibleFrame
        
        // 灵动岛尺寸：比刘海长 30px, 高 38px
        // 位于刘海下层，和状态栏重叠，围绕刘海居中，与屏幕顶部对齐
        let initialFrame = NSRect(
            x: (screenFrame.size.width) / 2 - (IslandConfiguration.compactWidth / 2) - IslandConfiguration.notchOffset,
            y: screenFrame.size.height + IslandConfiguration.compactHeight + 96,
            width: IslandConfiguration.compactWidth,
            height: IslandConfiguration.compactHeight
        )
        
        window = NSPanel(
            contentRect: initialFrame,
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: false
        )
        
        // 将 panel 引用传递给 hostingView
        (hostingView as? ClickThroughHostingView<FloatingPanelRootView>)?.panel = window
        
        window?.contentView = hostingView
        window?.isOpaque = false
        window?.backgroundColor = .clear
        window?.ignoresMouseEvents = false
        
        // 根据系统版本设置窗口属性
        configureWindowProperties()
        
        window?.hasShadow = true
        window?.isMovableByWindowBackground = false // 禁用窗口移动，保持固定位置
    }
    
    /// 配置窗口属性
    private func configureWindowProperties() {
        if ismacOS26OrLater() {
            // macOS 26.x 及以上
            window?.level = .statusBar
            window?.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .transient]
        } else if ismacOS13OrLater() {
            // macOS 13.x 及以上
            window?.level = .statusBar
            window?.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
        } else {
            // 较早版本
            window?.level = .floating
            window?.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        }
    }
    
    // MARK: - 公共方法
    
    func showPanel() {
        window?.makeKeyAndOrderFront(nil)
        isPanelVisible = true
    }
    
    func hidePanel() {
        window?.orderOut(nil)
        isPanelVisible = false
    }
    
    func togglePanel() {
        if isPanelVisible {
            hidePanel()
        } else {
            showPanel()
        }
    }
}

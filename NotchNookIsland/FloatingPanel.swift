import SwiftUI
import AppKit

// 自定义 NSHostingView 子类，实现鼠标事件穿透
class ClickThroughHostingView<V>: NSHostingView<V> where V: View {
    weak var panel: NSPanel?
    
    override func hitTest(_ point: NSPoint) -> NSView? {
        // 检查该点是否在非透明区域
        let view = super.hitTest(point)
        if view == self {
            // 如果点击的是 hosting view 本身，检查该点是否在实际内容上
            // 这里简化处理，只让灵动岛区域（黑色背景）捕获鼠标事件
            // 实际应用中可能需要更复杂的透明度检测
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

struct FloatingPanelRootView: View {
    @State private var isExpanded = false
    
    var body: some View {
        ContentView(isExpanded: $isExpanded)
    }
}

class FloatingPanelController: NSObject {
    private var window: NSPanel?
    private var isPanelVisible = true
    private var initialOrigin: NSPoint?
    private var mouseDownPoint: NSPoint?
    
    override init() {
        super.init()
        setupWindow()
    }
    
    // 系统版本检测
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
    
    private func setupWindow() {
        let contentView = FloatingPanelRootView()
        let hostingView = ClickThroughHostingView(rootView: contentView)
        hostingView.wantsLayer = true
        
        // 灵动岛尺寸：比刘海长30px, 高38px
        let initialWidth: CGFloat = 290 // 展开时的宽度
        let compactHeight: CGFloat = 50 // 展开时的高度
        guard let mainScreen = NSScreen.main else { return }
        let screenFrame = mainScreen.visibleFrame
        // 位于刘海下层，和状态栏重叠，围绕刘海居中，与屏幕顶部对齐
        let initialFrame = NSRect(
            x: (screenFrame.size.width)/2 - (initialWidth/2) - 156,
            // 与状态栏顶部边框对齐
            y: screenFrame.size.height + compactHeight + 96,
            width: initialWidth,
            height: compactHeight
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
        window?.ignoresMouseEvents = true // 默认忽略鼠标事件
        
        // 根据系统版本设置窗口属性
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
        
        window?.ignoresMouseEvents = false
        window?.hasShadow = true
        window?.isMovableByWindowBackground = false // 禁用窗口移动，保持固定位置
    }
    
    func showPanel() {
        window?.makeKeyAndOrderFront(nil)
        isPanelVisible = true
    }
    
    func togglePanel() {
        if isPanelVisible {
            window?.orderOut(nil)
        } else {
            window?.makeKeyAndOrderFront(nil)
        }
        isPanelVisible.toggle()
    }
}

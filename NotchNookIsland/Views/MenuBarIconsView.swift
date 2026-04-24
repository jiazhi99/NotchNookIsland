import SwiftUI

/// 菜单栏图标视图
struct MenuBarIconsView: View {
    @StateObject private var viewModel = MenuBarIconsViewModel()
    let isExpanded: Bool
    
    var body: some View {
        VStack(spacing: 16) {
            // 系统状态图标
            systemStatusIcons
            
            // 快捷操作
            quickActions
        }
        .padding(16)
    }
    
    /// 系统状态图标
    private var systemStatusIcons: some View {
        HStack(spacing: 16) {
            ForEach(viewModel.menuItems.prefix(3)) { item in
                StatusIconButton(item: item)
            }
            
            // 音量控制（带 Popover）
            volumeControl
            
            // 亮度控制（带 Popover）
            brightnessControl
        }
    }
    
    /// 音量控制按钮
    private var volumeControl: some View {
        Button(action: { viewModel.showingVolumePopover.toggle() }) {
            Image(systemName: "speaker.wave.2")
                .font(.system(size: 18))
                .foregroundColor(.white)
        }
        .buttonStyle(.borderless)
        .help("Volume")
        .popover(isPresented: $viewModel.showingVolumePopover) {
            VolumePopoverView(viewModel: viewModel)
        }
    }
    
    /// 亮度控制按钮
    private var brightnessControl: some View {
        Button(action: { viewModel.showingBrightnessPopover.toggle() }) {
            Image(systemName: "sun.max")
                .font(.system(size: 18))
                .foregroundColor(.white)
        }
        .buttonStyle(.borderless)
        .help("Brightness")
        .popover(isPresented: $viewModel.showingBrightnessPopover) {
            BrightnessPopoverView(viewModel: viewModel)
        }
    }
    
    /// 快捷操作按钮
    private var quickActions: some View {
        HStack(spacing: 12) {
            QuickActionButton(title: "设置", icon: "gear")
            QuickActionButton(title: "托盘", icon: "tray")
        }
    }
}

/// 状态图标按钮组件
struct StatusIconButton: View {
    let item: MenuBarItem
    
    var body: some View {
        Button(action: {}) {
            Image(systemName: item.iconName)
                .font(.system(size: 18))
                .foregroundColor(.white)
        }
        .buttonStyle(.borderless)
        .help(item.displayName)
    }
}

/// 快捷操作按钮组件
struct QuickActionButton: View {
    let title: String
    let icon: String
    
    var body: some View {
        Button(action: {}) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 12))
                Text(title)
                    .font(.system(size: 12))
            }
            .foregroundColor(.white)
            .padding(6)
            .background(Color.white.opacity(0.1))
            .cornerRadius(4)
        }
        .buttonStyle(.borderless)
    }
}

/// 音量 Popover 视图
struct VolumePopoverView: View {
    @ObservedObject var viewModel: MenuBarIconsViewModel
    
    var body: some View {
        VStack {
            Text("Volume")
                .font(.headline)
                .foregroundColor(.white)
            
            Slider(value: $viewModel.volume, in: 0...1) { _ in
                viewModel.adjustVolume(viewModel.volume)
            }
            .frame(width: 150)
        }
        .padding()
        .background(Color.black.opacity(0.8))
        .cornerRadius(8)
    }
}

/// 亮度 Popover 视图
struct BrightnessPopoverView: View {
    @ObservedObject var viewModel: MenuBarIconsViewModel
    
    var body: some View {
        VStack {
            Text("Brightness")
                .font(.headline)
                .foregroundColor(.white)
            
            Slider(value: $viewModel.brightness, in: 0...1) { _ in
                viewModel.adjustBrightness(viewModel.brightness)
            }
            .frame(width: 150)
        }
        .padding()
        .background(Color.black.opacity(0.8))
        .cornerRadius(8)
    }
}

#Preview {
    MenuBarIconsView(isExpanded: true)
        .frame(width: 200, height: 158)
        .background(Color.black)
}

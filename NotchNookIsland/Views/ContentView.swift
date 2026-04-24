import SwiftUI

/// 灵动岛主内容视图
struct ContentView: View {
    @StateObject private var viewModel = IslandPanelViewModel()
    
    var body: some View {
        ZStack {
            // 透明背景，允许鼠标事件穿透
            Color.clear
                .frame(width: 600, height: 350)
                .allowsHitTesting(false)
            
            // 从中心出发的展开动画，只向左右和向下延伸
            VStack(spacing: 0) {
                if viewModel.isExpanded {
                    // 顶部标签栏
                    topBar
                }
                
                // 主内容区域
                mainContent
            }
            .frame(
                width: viewModel.isExpanded ? IslandConfiguration.expandedWidth : IslandConfiguration.compactWidth,
                height: viewModel.isExpanded ? IslandConfiguration.expandedHeight : IslandConfiguration.compactHeight
            )
            .background(Color.black)
            .cornerRadius(IslandConfiguration.cornerRadius)
            .contentShape(RoundedRectangle(cornerRadius: IslandConfiguration.cornerRadius))
            .scaleEffect(viewModel.isExpanded ? 1.0 : 0.9, anchor: .top)
            .offset(y: viewModel.isExpanded ? 38 : 0)
            .animation(.spring(response: 0.4, dampingFraction: 0.7), value: viewModel.isExpanded)
            .onHover { hovering in
                viewModel.handleHover(hovering)
            }
        }
    }
    
    /// 顶部标签栏
    private var topBar: some View {
        HStack {
            HStack(spacing: 8) {
                Image(systemName: "lightbulb.fill")
                    .foregroundColor(.white)
                Text("Nook")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.white)
            }
            .padding(.leading, 16)
            
            Button(action: {}) {
                HStack(spacing: 4) {
                    Image(systemName: "briefcase")
                        .foregroundColor(.white.opacity(0.8))
                    Text("托盘")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.8))
                }
            }
            .buttonStyle(.borderless)
            
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "gear")
                    .foregroundColor(.white.opacity(0.8))
                    .font(.system(size: 14))
            }
            .buttonStyle(.borderless)
            .padding(.trailing, 16)
        }
        .padding(.vertical, 8)
        .background(Color.black.opacity(0.8))
    }
    
    /// 主内容区域
    private var mainContent: some View {
        HStack(spacing: 0) {
            // 左侧：实时状态卡片区（媒体播放器）
            MediaPlayerView(isExpanded: viewModel.isExpanded)
            
            if viewModel.isExpanded {
                // 分割线
                Divider()
                    .background(Color.white.opacity(0.2))
                
                // 右侧：菜单栏映射区
                MenuBarIconsView(isExpanded: viewModel.isExpanded)
            } else {
                // 折叠状态下只显示 MediaPlayerView 中的内容
                Spacer()
            }
        }
    }
}

#Preview {
    ContentView()
        .frame(width: 600, height: 350)
        .background(Color.gray)
}

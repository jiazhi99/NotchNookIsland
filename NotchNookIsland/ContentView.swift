import SwiftUI

struct ContentView: View {
    @Binding var isExpanded: Bool
    @State private var isHovering = false
    @State private var hoverTask: Task<Void, Never>?
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            // 透明背景，允许鼠标事件穿透
            Color.clear
                .frame(width: 600, height: 350)
                .allowsHitTesting(false)
            
            // 从中心出发的展开动画，只向左右和向下延伸
            VStack(spacing: 0) {
                if isExpanded {
                    // 顶部标签栏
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
                
                // 主内容区域
                HStack(spacing: 0) {
                    // 左侧：实时状态卡片区（媒体播放器）
                    MediaPlayerView(isExpanded: isExpanded)
                    
                    if isExpanded {
                        // 分割线
                        Divider()
                            .background(Color.white.opacity(0.2))
                        
                        // 右侧：菜单栏映射区
                        MenuBarIconsView(isExpanded: isExpanded)
                    } else {
                        // 折叠状态下只显示 MediaPlayerView 中的内容
                        Spacer()
                    }
                }
            }
            .frame(width: isExpanded ? 524 : 290, height: isExpanded ? 158 : 50)
            .background(Color.black)
            .cornerRadius(14)
            .contentShape(RoundedRectangle(cornerRadius: 14)) // 设置内容形状，只让这个区域捕获鼠标事件
            .scaleEffect(isExpanded ? 1.0 : 0.9, anchor: .top)
            .offset(y: isExpanded ? 38 : 0) // 展开时向下移动38px
            .animation(.spring(response: 0.4, dampingFraction: 0.7), value: isExpanded)
            .onHover { hovering in
                // 取消之前的任务
                hoverTask?.cancel()
                
                isHovering = hovering
                
                if hovering {
                    // 鼠标悬停超过0.15秒后展开，确保有足够时间识别稳定悬停
                    hoverTask = Task {
                        try? await Task.sleep(nanoseconds: 150_000_000) // 0.15秒
                        if isHovering && !isAnimating {
                            isAnimating = true
                            withAnimation(.linear(duration: 0.4)) {
                                isExpanded = true
                            }
                            // 动画结束后重置动画状态
                            try? await Task.sleep(nanoseconds: 400_000_000) // 等待动画完成
                            isAnimating = false
                        }
                    }
                } else {
                    // 鼠标离开后立即折叠，无延迟
                    hoverTask = Task {
                        if !isHovering && !isAnimating {
                            isAnimating = true
                            withAnimation(.linear(duration: 0.2)) {
                                isExpanded = false
                            }
                            // 动画结束后重置动画状态
                            try? await Task.sleep(nanoseconds: 200_000_000) // 等待动画完成
                            isAnimating = false
                        }
                    }
                }
            }
        }
    }
}

struct TextEditorToolsView: View {
    var body: some View {
        VStack(spacing: 12) {
            // 文本输入区域
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color(red: 0.2, green: 0.2, blue: 0.2))
                    .frame(width: 300, height: 80)
                Text("在这里输入文本...")
                    .foregroundColor(.white.opacity(0.6))
                    .font(.system(size: 12))
            }
            
            // 文本工具
            HStack(spacing: 12) {
                // 颜色选择
                HStack(spacing: 6) {
                    Button(action: {}) {
                        Circle()
                            .fill(.blue)
                            .frame(width: 20, height: 20)
                            .overlay(Circle().stroke(.white, lineWidth: 2))
                    }
                    .buttonStyle(.borderless)
                }
                
                Spacer()
                
                // 字体工具
                HStack(spacing: 8) {
                    Button(action: {}) {
                        Text("小")
                            .font(.system(size: 10, weight: .regular))
                            .foregroundColor(.white)
                            .padding(4)
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(4)
                    }
                    .buttonStyle(.borderless)
                    
                    Button(action: {}) {
                        Text("B")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                            .padding(4)
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(4)
                    }
                    .buttonStyle(.borderless)
                    
                    Button(action: {}) {
                        Text("I")
                            .font(.system(size: 12, weight: .regular))
                            .italic()
                            .foregroundColor(.white)
                            .padding(4)
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(4)
                    }
                    .buttonStyle(.borderless)
                    
                    Button(action: {}) {
                        Text("U")
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(.white)
                            .underline()
                            .padding(4)
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(4)
                    }
                    .buttonStyle(.borderless)
                }
            }
        }
        .padding(16)
    }
}

struct MenuBarMappingView: View {
    var body: some View {
        VStack(spacing: 8) {
            // 系统状态图标
            HStack(spacing: 12) {
                Button(action: {}) {
                    Image(systemName: "wifi")
                        .font(.system(size: 16))
                        .foregroundColor(.white)
                }
                .buttonStyle(.borderless)
                
                Button(action: {}) {
                    Image(systemName: "antenna.radiowaves.left.and.right")
                        .font(.system(size: 16))
                        .foregroundColor(.white)
                }
                .buttonStyle(.borderless)
                
                Button(action: {}) {
                    Image(systemName: "battery.100")
                        .font(.system(size: 16))
                        .foregroundColor(.white)
                }
                .buttonStyle(.borderless)
                
                Button(action: {}) {
                    Image(systemName: "speaker.wave.2")
                        .font(.system(size: 16))
                        .foregroundColor(.white)
                }
                .buttonStyle(.borderless)
                
                Button(action: {}) {
                    Image(systemName: "sun.max")
                        .font(.system(size: 16))
                        .foregroundColor(.white)
                }
                .buttonStyle(.borderless)
            }
            
            // 快捷操作
            HStack(spacing: 8) {
                Button(action: {}) {
                    Text("设置")
                        .font(.system(size: 12))
                        .foregroundColor(.white)
                        .padding(4)
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(4)
                }
                .buttonStyle(.borderless)
                
                Button(action: {}) {
                    Text("托盘")
                        .font(.system(size: 12))
                        .foregroundColor(.white)
                        .padding(4)
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(4)
                }
                .buttonStyle(.borderless)
            }
        }
        .padding(12)
    }
}

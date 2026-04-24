import SwiftUI
import Combine

/// 媒体播放器视图模型
class MediaPlayerViewModel: ObservableObject {
    @Published var currentTrackIndex = 0
    @Published var isPlaying = true
    @Published var albumArtwork: NSImage?
    
    private let mockTracks: [MediaTrack] = [
        MediaTrack(title: "夏灿", artist: "大梦 (Live)", album: "夏灿", artworkURL: "https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=music%20album%20cover%20with%20warm%20colors&image_size=square"),
        MediaTrack(title: "Space Oddity", artist: "David Bowie", album: "Space Oddity"),
        MediaTrack(title: "Bohemian Rhapsody", artist: "Queen", album: "A Night at the Opera")
    ]
    
    var currentTrack: MediaTrack {
        mockTracks[currentTrackIndex]
    }
    
    init() {
        loadAlbumArtwork()
    }
    
    /// 加载专辑封面
    func loadAlbumArtwork() {
        guard let url = currentTrack.artworkURL else {
            setDefaultArtwork()
            return
        }
        
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            DispatchQueue.main.async {
                if let data = data, let image = NSImage(data: data) {
                    self?.albumArtwork = image
                } else {
                    self?.setDefaultArtwork()
                }
            }
        }.resume()
    }
    
    /// 设置默认封面
    private func setDefaultArtwork() {
        albumArtwork = NSImage(named: "person")
    }
    
    /// 切换播放状态
    func togglePlay() {
        isPlaying.toggle()
    }
    
    /// 下一首
    func nextTrack() {
        currentTrackIndex = (currentTrackIndex + 1) % mockTracks.count
        loadAlbumArtwork()
    }
    
    /// 上一首
    func previousTrack() {
        currentTrackIndex = (currentTrackIndex - 1 + mockTracks.count) % mockTracks.count
        loadAlbumArtwork()
    }
}

/// 灵动岛面板视图模型
class IslandPanelViewModel: ObservableObject {
    @Published var isExpanded = false
    @Published private(set) var isHovering = false
    @Published private(set) var isAnimating = false
    
    private var hoverTask: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()
    
    /// 处理悬停事件
    func handleHover(_ hovering: Bool) {
        hoverTask?.cancel()
        isHovering = hovering
        
        if hovering {
            scheduleExpand()
        } else {
            scheduleCollapse()
        }
    }
    
    /// 计划展开
    private func scheduleExpand() {
        hoverTask = Task {
            try? await Task.sleep(nanoseconds: UInt64(IslandConfiguration.hoverDelay * 1_000_000_000))
            if isHovering && !isAnimating {
                await MainActor.run {
                    expand()
                }
            }
        }
    }
    
    /// 计划折叠
    private func scheduleCollapse() {
        hoverTask = Task {
            if !isHovering && !isAnimating {
                await MainActor.run {
                    collapse()
                }
            }
        }
    }
    
    /// 展开动画
    private func expand() {
        isAnimating = true
        withAnimation(.linear(duration: IslandConfiguration.expandAnimationDuration)) {
            isExpanded = true
        }
        
        Task {
            try? await Task.sleep(nanoseconds: UInt64(IslandConfiguration.expandAnimationDuration * 1_000_000_000))
            await MainActor.run {
                isAnimating = false
            }
        }
    }
    
    /// 折叠动画
    private func collapse() {
        isAnimating = true
        withAnimation(.linear(duration: IslandConfiguration.collapseAnimationDuration)) {
            isExpanded = false
        }
        
        Task {
            try? await Task.sleep(nanoseconds: UInt64(IslandConfiguration.collapseAnimationDuration * 1_000_000_000))
            await MainActor.run {
                isAnimating = false
            }
        }
    }
    
    /// 手动切换展开/折叠状态
    func toggle() {
        hoverTask?.cancel()
        if isExpanded {
            collapse()
        } else {
            expand()
        }
    }
}

/// 菜单栏图标视图模型
class MenuBarIconsViewModel: ObservableObject {
    @Published var volume: Double = 0.7
    @Published var brightness: Double = 0.8
    @Published var showingVolumePopover = false
    @Published var showingBrightnessPopover = false
    
    let menuItems: [MenuBarItem] = MenuBarItem.defaultItems
    
    func adjustVolume(_ newValue: Double) {
        volume = newValue
        // TODO: 实际调整系统音量
    }
    
    func adjustBrightness(_ newValue: Double) {
        brightness = newValue
        // TODO: 实际调整系统亮度
    }
}

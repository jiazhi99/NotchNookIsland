import Foundation

/// 媒体轨道信息模型
struct MediaTrack: Identifiable, Equatable {
    let id = UUID()
    let title: String
    let artist: String
    let album: String
    let artworkURL: URL?
    
    init(title: String, artist: String, album: String, artworkURL: String? = nil) {
        self.title = title
        self.artist = artist
        self.album = album
        self.artworkURL = artworkURL.flatMap { URL(string: $0) }
    }
}

/// 播放器状态枚举
enum PlaybackState: Equatable {
    case playing
    case paused
    case stopped
}

/// 媒体播放器数据模型
struct MediaPlayerState {
    var currentTrack: MediaTrack?
    var playbackState: PlaybackState = .paused
    var progress: Double = 0.0
    var duration: Double = 0.0
    var volume: Double = 1.0
    
    var isPlaying: Bool {
        playbackState == .playing
    }
}

/// 菜单栏图标项模型
struct MenuBarItem: Identifiable {
    let id: String
    let iconName: String
    let displayName: String
    var isEnabled: Bool = true
    
    static let wifi = MenuBarItem(id: "wifi", iconName: "wifi", displayName: "Wi-Fi")
    static let bluetooth = MenuBarItem(id: "bluetooth", iconName: "antenna.radiowaves.left.and.right", displayName: "Bluetooth")
    static let battery = MenuBarItem(id: "battery", iconName: "battery.100", displayName: "Battery")
    static let volume = MenuBarItem(id: "volume", iconName: "speaker.wave.2", displayName: "Volume")
    static let brightness = MenuBarItem(id: "brightness", iconName: "sun.max", displayName: "Brightness")
    
    static let defaultItems: [MenuBarItem] = [.wifi, .bluetooth, .battery, .volume, .brightness]
}

/// 岛的状态配置
struct IslandConfiguration {
    // 尺寸配置
    static let compactWidth: CGFloat = 290
    static let compactHeight: CGFloat = 50
    static let expandedWidth: CGFloat = 524
    static let expandedHeight: CGFloat = 158
    
    // 动画配置
    static let hoverDelay: Double = 0.15
    static let expandAnimationDuration: Double = 0.4
    static let collapseAnimationDuration: Double = 0.2
    
    // 位置配置
    static let notchOffset: CGFloat = 156 // 刘海半宽
    static let extraLength: CGFloat = 30 // 比刘海长的部分
    
    // 外观配置
    static let cornerRadius: CGFloat = 14
}

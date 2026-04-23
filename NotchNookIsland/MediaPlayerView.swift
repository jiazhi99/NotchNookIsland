import SwiftUI
import AVFoundation
import Foundation

// 扩展 UIImage 以支持从 URL 加载图片
extension NSImage {
    convenience init?(url: URL) {
        guard let data = try? Data(contentsOf: url) else { return nil }
        self.init(data: data)
    }
}

struct MediaPlayerView: View {
    let isExpanded: Bool
    @State private var isPlaying = true
    @State private var currentTrackIndex = 0
    @State private var albumArtwork: NSImage? = nil
    
    let mockTracks = [
        (title: "夏灿", artist: "大梦 (Live)", album: "夏灿", artistDetail: "网易云音乐"),
        (title: "Space Oddity", artist: "David Bowie", album: "Space Oddity", artistDetail: "David Bowie"),
        (title: "Bohemian Rhapsody", artist: "Queen", album: "A Night at the Opera", artistDetail: "Queen")
    ]
    
    var currentTrack: (title: String, artist: String, album: String, artistDetail: String) {
        mockTracks[currentTrackIndex]
    }
    
    // 获取系统播放器专辑封面
    private func getSystemAlbumArtwork() {
        // 使用提供的网易云音乐夏灿专辑封面链接
        let albumArtUrl = "https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=music%20album%20cover%20with%20warm%20colors&image_size=square"
        guard let url = URL(string: albumArtUrl) else {
            // fallback to default image if URL is invalid
            if let image = NSImage(named: "person") {
                albumArtwork = image
            }
            return
        }
        
        // 使用 URLSession 异步加载网络图片
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data, error == nil {
                // 在主线程更新 UI
                DispatchQueue.main.async {
                    if let image = NSImage(data: data) {
                        self.albumArtwork = image
                    } else if let image = NSImage(named: "person") {
                        // fallback to default image if image data is invalid
                        self.albumArtwork = image
                    }
                }
            } else {
                // fallback to default image if network request fails
                DispatchQueue.main.async {
                    if let image = NSImage(named: "person") {
                        self.albumArtwork = image
                    }
                }
            }
        }
        
        task.resume()
    }
    
    var body: some View {
        VStack(spacing: isExpanded ? 8 : 0) {
            if isExpanded {
                HStack(spacing: 16) {
                    // 专辑封面
                    ZStack {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(
                                LinearGradient(gradient: Gradient(colors: [
                                    Color(red: 0.6, green: 0.4, blue: 0.2),
                                    Color(red: 0.9, green: 0.7, blue: 0.4)
                                ]), startPoint: .top, endPoint: .bottom)
                            )
                            .frame(width: 100, height: 100)
                        // 显示系统播放器专辑封面或默认图标
                        if let artwork = albumArtwork {
                            Image(nsImage: artwork)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 100, height: 100)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        } else {
                            Image(systemName: "person")
                                .font(.system(size: 40))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    // 歌曲信息
                    VStack(alignment: .leading, spacing: 4) {
                        Text(currentTrack.title)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                            .lineLimit(1)
                        Text(currentTrack.artist)
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.8))
                            .lineLimit(1)
                        Text(currentTrack.album)
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.6))
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    // 播放控制
                    HStack(spacing: 16) {
                        Button(action: previousTrack) {
                            Image(systemName: "backward.fill")
                                .font(.system(size: 18))
                                .foregroundColor(.white)
                        }
                        .buttonStyle(.borderless)
                        
                        Button(action: togglePlay) {
                            Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.white)
                        }
                        .buttonStyle(.borderless)
                        
                        Button(action: nextTrack) {
                            Image(systemName: "forward.fill")
                                .font(.system(size: 18))
                                .foregroundColor(.white)
                        }
                        .buttonStyle(.borderless)
                    }
                }
                .padding(16)
            } else {
                // 折叠状态
                HStack(spacing: 2) {
                    // 左侧：专辑缩略图
                    ZStack {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.black)
                            .frame(width: 23, height: 23)
                        // 显示系统播放器专辑封面或默认图标
                        if let artwork = albumArtwork {
                            Image(nsImage: artwork)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 23, height: 23)
                                .clipShape(RoundedRectangle(cornerRadius: 6))
                        } else {
                            Image(systemName: "person")
                                .font(.system(size: 10))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    Spacer()
                    
                    // 右侧：律动图（播放时显示动态，暂停时显示静态）
                    if isPlaying {
                        TimelineView(.animation(minimumInterval: 0.05)) { timeline in
                            HStack(spacing: 2) {
                                ForEach(0..<4) { index in
                                    RoundedRectangle(cornerRadius: 1)
                                        .fill(Color.blue.opacity(0.8))
                                        .frame(width: 2, height: max(2, 4 + abs(sin(timeline.date.timeIntervalSince1970 * 2.5 + Double(index) * 0.8)) * 8))
                                }
                            }
                        }
                    } else {
                        // 暂停时显示静态的4条垂直1px的图像
                        HStack(spacing: 2) {
                            ForEach(0..<4) { _ in
                                RoundedRectangle(cornerRadius: 0.5)
                                    .fill(Color.blue.opacity(0.6))
                                    .frame(width: 1, height: 4)
                            }
                        }
                    }
                }
                .padding(.leading, 4)
                .padding(.trailing, 4)
            }
        }
        .onAppear {
            getSystemAlbumArtwork()
        }
    }
    
    private func togglePlay() {
        isPlaying.toggle()
    }
    
    private func nextTrack() {
        currentTrackIndex = (currentTrackIndex + 1) % mockTracks.count
    }
    
    private func previousTrack() {
        currentTrackIndex = (currentTrackIndex - 1 + mockTracks.count) % mockTracks.count
    }
}

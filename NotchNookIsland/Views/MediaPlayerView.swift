import SwiftUI

/// 媒体播放器视图
struct MediaPlayerView: View {
    @StateObject private var viewModel = MediaPlayerViewModel()
    let isExpanded: Bool
    
    var body: some View {
        VStack(spacing: isExpanded ? 8 : 0) {
            if isExpanded {
                expandedContent
            } else {
                compactContent
            }
        }
    }
    
    /// 展开状态内容
    private var expandedContent: some View {
        HStack(spacing: 16) {
            // 专辑封面
            albumArtwork(size: 100, cornerRadius: 8)
            
            // 歌曲信息
            trackInfo
            
            Spacer()
            
            // 播放控制
            playbackControls
        }
        .padding(16)
    }
    
    /// 折叠状态内容
    private var compactContent: some View {
        HStack(spacing: 2) {
            // 左侧：专辑缩略图
            albumArtwork(size: 23, cornerRadius: 6)
            
            Spacer()
            
            // 右侧：律动图（播放时显示动态，暂停时显示静态）
            nowPlayingIndicator
        }
        .padding(.leading, 4)
        .padding(.trailing, 4)
    }
    
    /// 专辑封面组件
    private func albumArtwork(size: CGFloat, cornerRadius: CGFloat) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(
                    LinearGradient(gradient: Gradient(colors: [
                        Color(red: 0.6, green: 0.4, blue: 0.2),
                        Color(red: 0.9, green: 0.7, blue: 0.4)
                    ]), startPoint: .top, endPoint: .bottom)
                )
                .frame(width: size, height: size)
            
            if let artwork = viewModel.albumArtwork {
                Image(nsImage: artwork)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: size, height: size)
                    .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            } else {
                Image(systemName: "person")
                    .font(.system(size: size * 0.4))
                    .foregroundColor(.white.opacity(0.8))
            }
        }
    }
    
    /// 歌曲信息
    private var trackInfo: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(viewModel.currentTrack.title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
                .lineLimit(1)
            
            Text(viewModel.currentTrack.artist)
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.8))
                .lineLimit(1)
            
            Text(viewModel.currentTrack.album)
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.6))
                .lineLimit(1)
        }
    }
    
    /// 播放控制按钮
    private var playbackControls: some View {
        HStack(spacing: 16) {
            Button(action: viewModel.previousTrack) {
                Image(systemName: "backward.fill")
                    .font(.system(size: 18))
                    .foregroundColor(.white)
            }
            .buttonStyle(.borderless)
            
            Button(action: viewModel.togglePlay) {
                Image(systemName: viewModel.isPlaying ? "pause.fill" : "play.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.white)
            }
            .buttonStyle(.borderless)
            
            Button(action: viewModel.nextTrack) {
                Image(systemName: "forward.fill")
                    .font(.system(size: 18))
                    .foregroundColor(.white)
            }
            .buttonStyle(.borderless)
        }
    }
    
    /// 正在播放指示器
    private var nowPlayingIndicator: some View {
        Group {
            if viewModel.isPlaying {
                TimelineView(.animation(minimumInterval: 0.05)) { timeline in
                    audioWaveform(date: timeline.date)
                }
            } else {
                staticWaveform
            }
        }
    }
    
    /// 动态音频波形
    private func audioWaveform(date: Date) -> some View {
        HStack(spacing: 2) {
            ForEach(0..<4) { index in
                RoundedRectangle(cornerRadius: 1)
                    .fill(Color.blue.opacity(0.8))
                    .frame(
                        width: 2,
                        height: max(2, 4 + abs(sin(date.timeIntervalSince1970 * 2.5 + Double(index) * 0.8)) * 8)
                    )
            }
        }
    }
    
    /// 静态波形（暂停状态）
    private var staticWaveform: some View {
        HStack(spacing: 2) {
            ForEach(0..<4) { _ in
                RoundedRectangle(cornerRadius: 0.5)
                    .fill(Color.blue.opacity(0.6))
                    .frame(width: 1, height: 4)
            }
        }
    }
}

#Preview {
    MediaPlayerView(isExpanded: true)
        .frame(width: 524, height: 158)
        .background(Color.black)
}

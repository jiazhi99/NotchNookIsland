import SwiftUI

struct MenuBarIconsView: View {
    let isExpanded: Bool
    @State private var showingVolumePopover = false
    @State private var showingBrightnessPopover = false
    @State private var volume: Double = 0.7
    @State private var brightness: Double = 0.8
    
    let icons = [
        (id: "wifi", icon: "wifi", name: "Wi-Fi"),
        (id: "bluetooth", icon: "antenna.radiowaves.left.and.right", name: "Bluetooth"),
        (id: "battery", icon: "battery.100", name: "Battery")
    ]
    
    var body: some View {
        VStack(spacing: 16) {
            // 系统状态图标
            HStack(spacing: 16) {
                ForEach(icons, id: \.id) { icon in
                    Button(action: {}) {
                        Image(systemName: icon.icon)
                            .font(.system(size: 18))
                            .foregroundColor(.white)
                    }
                    .buttonStyle(.borderless)
                    .help(icon.name)
                }
                
                Button(action: { showingVolumePopover.toggle() }) {
                    Image(systemName: "speaker.wave.2")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                }
                .buttonStyle(.borderless)
                .help("Volume")
                .popover(isPresented: $showingVolumePopover) {
                    VStack {
                        Text("Volume")
                            .font(.headline)
                            .foregroundColor(.white)
                        Slider(value: $volume, in: 0...1)
                            .frame(width: 150)
                    }
                    .padding()
                    .background(Color.black.opacity(0.8))
                    .cornerRadius(8)
                }
                
                Button(action: { showingBrightnessPopover.toggle() }) {
                    Image(systemName: "sun.max")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                }
                .buttonStyle(.borderless)
                .help("Brightness")
                .popover(isPresented: $showingBrightnessPopover) {
                    VStack {
                        Text("Brightness")
                            .font(.headline)
                            .foregroundColor(.white)
                        Slider(value: $brightness, in: 0...1)
                            .frame(width: 150)
                    }
                    .padding()
                    .background(Color.black.opacity(0.8))
                    .cornerRadius(8)
                }
            }
            
            // 快捷操作
            HStack(spacing: 12) {
                Button(action: {}) {
                    Text("设置")
                        .font(.system(size: 12))
                        .foregroundColor(.white)
                        .padding(6)
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(4)
                }
                .buttonStyle(.borderless)
                
                Button(action: {}) {
                    Text("托盘")
                        .font(.system(size: 12))
                        .foregroundColor(.white)
                        .padding(6)
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(4)
                }
                .buttonStyle(.borderless)
            }
        }
        .padding(16)
    }
}

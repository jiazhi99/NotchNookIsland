import SwiftUI

@main
struct NotchNookIslandApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        Settings {
            EmptyView()
        }
        MenuBarExtra("NotchNook", systemImage: "sparkles") {
            Button("Show/Hide Floating Panel") {
                appDelegate.togglePanel()
            }
            Divider()
            Button("Quit") {
                NSApplication.shared.terminate(nil)
            }
        }
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    var floatingPanel: FloatingPanelController?
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        floatingPanel = FloatingPanelController()
        floatingPanel?.showPanel()
    }
    
    func togglePanel() {
        floatingPanel?.togglePanel()
    }
}

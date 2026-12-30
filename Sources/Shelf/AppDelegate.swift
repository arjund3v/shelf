import AppKit

class AppDelegate: NSObject, NSApplicationDelegate {
    var panel: NSPanel?

    func applicationDidFinishLaunching(_ notification: Notification) {
        
        // Checks if screen is actually opened, if not we see early exit and return out of the function immediately
        guard let screen = NSScreen.main,
              let left = screen.auxiliaryTopLeftArea,
              let right = screen.auxiliaryTopRightArea else {
            print("No notch found")
            return
        }
        
        // Calculate top center of screen
        let width = screen.frame.width - left.width - right.width + 40
        let height = screen.safeAreaInsets.top
        let x = screen.frame.midX - width / 2
        let y = screen.frame.maxY - height
        
        // Creates a panel UI component
        let panel = NSPanel(
            contentRect: NSRect(x: x, y: y, width: width, height: height),
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: false
        )
        
        panel.backgroundColor = .red
        panel.hidesOnDeactivate = false
        panel.level = .screenSaver
        panel.orderFrontRegardless()
        
        self.panel = panel
    }
}

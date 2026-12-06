import QtQuick
import Quickshell
import Quickshell.Wayland

ShellRoot {
    Variants {
        model: Quickshell.screens   // one window per monitor

        PanelWindow {
            required property var modelData
            screen: modelData

            // Anchor all four edges to fill the screen
            anchors { top: true; bottom: true; left: true; right: true }

            // Don't reserve space or push other windows around
            exclusionMode: ExclusionMode.Ignore

            // Draw above normal windows (and above fullscreen apps)
            WlrLayershell.layer: WlrLayer.Overlay

            // Take keyboard input (use None for a click-through/visual-only surface)
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

            color: "#cc000000"   // or "transparent"

            Text {
                anchors.centerIn: parent
                text: "Fullscreen!"
                color: "white"
                font.pixelSize: 48
            }
        }
    }
}

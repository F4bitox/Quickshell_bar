import Quickshell
import Quickshell.Io
import QtQuick

import qs.components.bar
import qs.services

Scope {
    Variants {
        model: Quickshell.screens
        delegate: Component {
            TopBar {}
        }
    }

    IpcHandler {
        target: "powerMenu"

        function toggle(): void {
            PowerMenuActive.active = !PowerMenuActive.active;
        }
    }
}
import Quickshell
import QtQuick

import qs.components.bar

Scope {
    Variants {
        model: Quickshell.screens
        delegate: Component {
            TopBar {}
        }
    }   
}
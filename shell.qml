import Quickshell
import QtQuick

import qs.components.clusters

Scope {
    Variants {
        model: Quickshell.screens
        delegate: Component {
            TopBar {}
        }
    }   
}
import Quickshell
import Quickshell.Io

Scope {
    id: root

    function suspend()  { suspendProc.running = true }
    function logout()   { logoutProc.running = true }
    function reboot()   { rebootProc.running = true }
    function poweroff() { poweroffProc.running = true }

    Process {
        id: suspendProc
        command: ["systemctl", "suspend"]
    }

    Process {
        id: logoutProc
        command: ["systemd-run", "--user", "sh", "-c",
            "hyprshutdown --no-fork -t 'Cerrando sesión...' >/dev/null 2>&1"]
    }

    Process {
        id: rebootProc
        command: ["systemd-run", "--user", "sh", "-c",
            "hyprshutdown --no-fork -t 'Reiniciando...' --post-cmd 'systemctl reboot' >/dev/null 2>&1"]
    }

    Process {
        id: poweroffProc
        command: ["systemd-run", "--user", "sh", "-c",
            "hyprshutdown --no-fork -t 'Apagando...' --post-cmd 'systemctl poweroff' >/dev/null 2>&1"]
    }
}
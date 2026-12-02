import Quickshell
import GlassTopbar
import GlassDock
import GlassLauncher
import GlassSettings
import GlassUI

ShellRoot {
    Topbar { screen: Theme.targetScreen || Quickshell.screens[0] }
    Dock { screen: Theme.targetScreen || Quickshell.screens[0] }
    Launcher { }
    Preferences { }
}

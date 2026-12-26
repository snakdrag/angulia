pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import Quickshell.Wayland

Singleton {

    // Active toplevel or null.
    // NOTE
    // If multiple are active, this will be the most recently activated one.
    // Usually compositors will not report more than one toplevel as active at a time.
    readonly property Toplevel activeToplevel: (ToplevelManager.activeToplevel)

    // All toplevel windows exposed by the compositor.
    // ObjectModel<Toplevel>
    readonly property ObjectModel toplevels: (ToplevelManager.toplevels)
}
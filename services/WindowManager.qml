pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import Quickshell.WindowManager

Singleton {

    // All windowset projections tracked by the WM. Does not include internal projections from screenProjection().
    readonly property list<WindowsetProjection> windowsetProjections: (WindowManager.windowsetProjections)

    // All windowsets tracked by the WM across all projections.
    readonly property list<Windowset> windowsets: (WindowManager.windowsets)

    // Returns an internal WindowsetProjection that covers a single screen and contains all windowsets on that screen,
    // regardless of the WM-specified projection.
    // Depending on how the WM lays out its actual projections, multiple ScreenProjections may contain the same Windowsets.
    function screenProjection(screen: ShellScreen): ScreenProjection
    {
        return WindowManager.screenProjection(screen);
    }
}
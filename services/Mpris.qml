pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import Quickshell.Services.Mpris

Singleton {

    // All connected MPRIS players.
    // ObjectModel<MprisPlayer>
    readonly property ObjectModel players: (Mpris.players)
}
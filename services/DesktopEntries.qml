pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell

Singleton {

    // All desktop entries of type Application that are not Hidden or NoDisplay.
    // ObjectModel<DesktopEntry>
    readonly property ObjectModel applications: (DesktopEntries.applications)

    // Look up a desktop entry by name. Includes NoDisplay entries. May return null.
    // While this function requires an exact match,
    // heuristicLookup() will correctly find an entry more often and is generally more useful.
    function byId(id: string): DesktopEntry
    {
        return DesktopEntries.byId(id);
    }

    // Look up a desktop entry by name using heuristics.
    // Unlike byId(), if no exact matches are found this function will try to guess - potentially incorrectly. May return null.
    function heuristicLookup(name: string): DesktopEntry
    {
        return DesktopEntries.heuristicLookup(name);
    }

    function search(text: string): list<var>
    {
        function isSubsequence(source, query)
        {
            let pos = 0;
            for (const char of query.trim().toLowerCase())
            {
                pos = (source ?? "").toLowerCase().indexOf(char, pos) + 1;
                if (pos === 0) return false;
            }
            return true;
        }
        return this.applications.values.filter(
            (entry) => {return isSubsequence(entry.name, text) || isSubsequence(entry.id, text);}
        ).sort((a, b) => a.name.localeCompare(b.name));
    }
}
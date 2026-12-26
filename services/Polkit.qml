pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import Quickshell.Services.Polkit

Singleton {

    readonly property bool lock: (this.inputPrompt === "")

    readonly property PolkitAgent agent: (_agent)

    // Indicates whether the agent registered successfully and is in use.
    readonly property bool isRegistered: (this.agent.isRegistered)

    // The current authentication state if an authentication request is active.
    // Null when no authentication request is active.
    readonly property AuthFlow flow: (this.agent.flow)

    // Indicates an ongoing authentication request.
    // If this is true, other properties such as message and iconName will also be populated with relevant information.
    readonly property bool isActive: (this.agent.isActive)

    // Indicates whether the authentication request was successful.
    readonly property bool isSuccessful: (this.flow?.isSuccessful ?? false)

    // An additional message to present to the user.
    // This may be used to show errors or supplementary information.
    // See supplementaryIsError to determine if this is an error message.
    readonly property string supplementaryMessage: (this.flow?.supplementaryMessage ?? "")

    // A cookie that identifies this authentication request.
    // This is an internal identifier and not recommended to show to users.
    readonly property string cookie: (this.flow?.cookie ?? "")

    // Indicates whether the current authentication request was cancelled.
    readonly property bool isCancelled: (this.flow?.isCancelled ?? false)

    // Indicates whether the user’s response should be visible. (e.g. for passwords this should be false)
    readonly property bool responseVisible: (this.flow?.responseVisible ?? false)

    // The icon to present to the user in association with the message.
    // The icon name follows the FreeDesktop icon naming specification.
    // Use Quickshell.iconPath() to resolve the icon name to an actual file path for display.
    readonly property string iconName: (this.flow?.iconName ?? "")

    // Has the authentication request been completed.
    readonly property bool isCompleted: (this.flow?.isCompleted ?? false)

    // The list of identities that may be used to authenticate.
    // Each identity may be a user or a group. You may select any of them to authenticate by setting
    // selectedIdentity. By default, the first identity in the list is selected.
    readonly property list<var> identities: (this.flow?.identities ?? [])

    // The action ID represents the action that is being authorized.
    // This is a machine-readable identifier.
    readonly property string actionId: (this.flow?.actionId ?? "")

    // This message is used to prompt the user for required input.
    readonly property string inputPrompt: (this.flow?.inputPrompt ?? "")

    // Indicates that a response from the user is required from the user, typically a password.
    readonly property bool isResponseRequired: (this.flow?.isResponseRequired ?? false)

    // The main message to present to the user.
    readonly property string message: (this.flow?.message ?? "")

    // Indicates whether the supplementary message is an error.
    readonly property bool supplementaryIsError: (this.flow?.supplementaryIsError ?? false)

    // Indicates whether an authentication attempt has failed at least once during this authentication flow.
    readonly property bool failed: (this.flow?.failed ?? false)

    PolkitAgent {
        id: _agent

        // // The D-Bus path that this agent listener will use.
        // // If not set, a default of /org/quickshell/Polkit will be used.
        // path: "/org/quickshell/Polkit"

        // // Indicates whether the agent registered successfully and is in use.
        // readonly property bool isRegistered

        // // The current authentication state if an authentication request is active.
        // // Null when no authentication request is active.
        // readonly property AuthFlow flow

        // // Indicates an ongoing authentication request.
        // // If this is true, other properties such as message and iconName will also be populated with relevant information.
        // readonly property bool isActive
    }

    // Cancel the ongoing authentication request from the user side.
    function cancelAuthenticationRequest(): void
    {
        this.flow?.cancelAuthenticationRequest();
    }

    // Submit a response to a request that was previously emitted. Typically the password.
    function submit(value: string): void
    {
        this.flow?.submit(value);
    }
}
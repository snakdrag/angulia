pragma ComponentBehavior: Bound
pragma Singleton
import Quickshell
import Quickshell.Services.Pam

Singleton {
    id: _

    readonly property bool lock: (this.context.lock)

    // Connection to pam. See the module documentation for pam configuration advice.
    readonly property PamContext context: (_context)

    // If the last message should be shown as an error.
    readonly property bool messageIsError: (this.context.messageIsError)

    // If pam currently wants a response.
    // Responses can be returned with the respond() function.
    readonly property bool responseRequired: (this.context.responseRequired)

    // If the user’s response should be visible. Only valid when responseRequired is true.
    readonly property bool responseVisible: (this.context.responseVisible)

    // The last message sent by pam.
    readonly property string message: (this.context.message)

    signal failed()

    signal succeeded()

    PamContext {
        id: _context

        property string text: ("")

        property bool lock: (false)

        // // If the pam context is actively performing an authentication.
        // // Setting this value behaves exactly the same as calling start() and abort().
        // active: undefined

        // // If the last message should be shown as an error.
        // readonly property bool messageIsError

        // // If pam currently wants a response.
        // // Responses can be returned with the respond() function.
        // readonly property bool responseRequired


        // // If the user’s response should be visible. Only valid when responseRequired is true.
        // readonly property bool responseVisible

        // The pam configuration to use. Defaults to “login”.
        // The configuration should name a file inside configDirectory.
        // This property may not be set while active is true.
        config: "login"

        // // The last message sent by pam.
        // readonly property string message

        // // The user to authenticate as. If unset the current user will be used.
        // // This property may not be set while active is true.
        // user: undefined

        // // The pam configuration directory to use. Defaults to “/etc/pam.d”.
        // // The configuration directory is resolved relative to the current file if not an absolute path.
        // // On FreeBSD this property is ignored as the pam configuration directory cannot be changed.
        // // This property may not be set while active is true.
        // configDirectory: undefined

        // Emitted whenever pam sends a new message, after the change signals for message, messageIsError, and responseRequired.
        onPamMessage: if (this.responseRequired) { this.respond(this.text); this.text = ""; }

        // Emitted whenever authentication completes.
        onCompleted: result => { this.dealResult(result); this.text = ""; this.lock = false; }

        function dealResult(result: int): void
        {
            if (result === PamResult.Success)
            {
                _.succeeded();
            }
            else
            {
                _.failed();
            }
        }
    }

    // Abort a running authentication session.
    function abort(): void
    {
        this.context.abort();
        this.context.lock = false;
    }

    // Respond to pam.
    // May not be called unless responseRequired is true.
    function respond(response: string): void
    {
        this.context.respond(response);
    }

    // Start an authentication session. Returns if the session was started successfully.
    function start(): bool
    {
        return this.context.start();
    }

    function submit(value: string): void
    {
        this.context.text = value;
        if (this.start()) this.context.lock = true;
        else
        {
            this.context.text = "";
            this.context.lock = false;
            this.failed();
        }
    }
}
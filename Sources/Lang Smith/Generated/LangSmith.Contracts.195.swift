public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandboxes.Browser {
    public struct Attachments: Sendable {
        package let contract: LangSmithContracts.API
        package let name: String
    }
}

extension LangSmith.Path.V2.Sandboxes.Browser {
    public var attachments: LangSmith.Path.V2.Sandboxes.Browser.Attachments { .init(contract: contract, name: name) }
}

extension LangSmith.Path.V2.Sandboxes.Browser.Attachments {
    public func create(
        controller: LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Create.Controller? = nil,
        height: Int64? = nil,
        name: String? = nil,
        sandbox: String? = nil,
        shareLocalhost: Bool? = nil,
        unrestricted: Bool? = nil,
        width: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserAttachment {
        try await self.contract.v2.sandboxes.browsers.attachments.create(
            name: self.name,
            LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Create(
                controller: controller,
                height: height,
                name: name,
                sandbox: sandbox,
                shareLocalhost: shareLocalhost,
                unrestricted: unrestricted,
                width: width
            )
        )
    }
}

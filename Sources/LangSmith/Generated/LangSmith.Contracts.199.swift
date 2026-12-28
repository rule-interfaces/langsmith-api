public import LangSmith_Calls_1
public import LangSmith_Types
public import LangSmith_Types_2

extension LangSmith.Path.V2.Sandboxes.Browser.Attachment {
    public struct Tabs: Sendable {
        package let contract: LangSmithContracts.API
        package let name: String
        package let attachmentId: String
    }
}

extension LangSmith.Path.V2.Sandboxes.Browser.Attachment {
    public var tabs: LangSmith.Path.V2.Sandboxes.Browser.Attachment.Tabs { .init(contract: contract, name: name, attachmentId: attachmentId) }
}

extension LangSmith.Path.V2.Sandboxes.Browser.Attachment.Tabs {
    public func create(url: String? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserTab {
        try await self.contract.v2.sandboxes.browsers.attachments.tabs.create(
            name: self.name,
            attachmentId: self.attachmentId,
            LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs.Request.Create(url: url)
        )
    }
}

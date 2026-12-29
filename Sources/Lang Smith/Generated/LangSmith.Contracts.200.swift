public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandboxes.Browser.Attachment {
    public struct Tab: Sendable {
        package let contract: LangSmithContracts.API
        package let name: String
        package let attachmentId: String
        package let tabId: String
    }
}

extension LangSmith.Path.V2.Sandboxes.Browser.Attachment {
    public func tab(_ tabId: String) -> LangSmith.Path.V2.Sandboxes.Browser.Attachment.Tab { .init(contract: contract, name: name, attachmentId: attachmentId, tabId: tabId) }
}

extension LangSmith.Path.V2.Sandboxes.Browser.Attachment.Tab {
    public func delete() async throws(LangSmith.Failure) { try await self.contract.v2.sandboxes.browsers.attachments.tabs.delete(name: self.name, attachmentId: self.attachmentId, tabId: self.tabId) }
}

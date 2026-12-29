public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandboxes.Browser {
    public struct Attachment: Sendable {
        package let contract: LangSmithContracts.API
        package let name: String
        package let attachmentId: String
    }
}

extension LangSmith.Path.V2.Sandboxes.Browser {
    public func attachment(_ attachmentId: String) -> LangSmith.Path.V2.Sandboxes.Browser.Attachment { .init(contract: contract, name: name, attachmentId: attachmentId) }
}

extension LangSmith.Path.V2.Sandboxes.Browser.Attachment {
    public func update(height: Int64? = nil, width: Int64? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserAttachment {
        try await self.contract.v2.sandboxes.browsers.attachments.update(
            name: self.name,
            attachmentId: self.attachmentId,
            LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Update(height: height, width: width)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v2.sandboxes.browsers.attachments.delete(name: self.name, attachmentId: self.attachmentId) }

    public func controller(
        controller: LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Controller.ControllerValue? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserAttachment {
        try await self.contract.v2.sandboxes.browsers.attachments.controller(
            name: self.name,
            attachmentId: self.attachmentId,
            LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Controller(controller: controller)
        )
    }

    public func links(embedOrigins: [String]? = nil, ttlSeconds: Int64? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserWindowLinks {
        try await self.contract.v2.sandboxes.browsers.attachments.links(
            name: self.name,
            attachmentId: self.attachmentId,
            LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Links(embedOrigins: embedOrigins, ttlSeconds: ttlSeconds)
        )
    }
}

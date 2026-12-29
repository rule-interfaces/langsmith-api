public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1 {
    public struct PromptWebhooks: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var promptWebhooks: LangSmith.Path.V1.PromptWebhooks { .init(contract: contract) }
}

extension LangSmith.Path.V1.PromptWebhooks {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.PromptWebhook] { try await self.contract.v1.promptWebhooks.list() }

    public func create(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        headers: JSON? = nil,
        includePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        excludePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        triggers: [LangSmithContracts3.V1.PromptWebhooks.Request.Create.Triggers]? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.PromptWebhook {
        try await self.contract.v1.promptWebhooks.create(
            LangSmithContracts3.V1.PromptWebhooks.Request.Create(url: url, headers: headers, includePrompts: includePrompts, excludePrompts: excludePrompts, triggers: triggers, id: id)
        ).body
    }

    public func createReply(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        headers: JSON? = nil,
        includePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        excludePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        triggers: [LangSmithContracts3.V1.PromptWebhooks.Request.Create.Triggers]? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts3.V1.PromptWebhooks.Reply.CreateHeaders, LangSmith.PromptWebhook> {
        try await self.contract.v1.promptWebhooks.create(
            LangSmithContracts3.V1.PromptWebhooks.Request.Create(url: url, headers: headers, includePrompts: includePrompts, excludePrompts: excludePrompts, triggers: triggers, id: id)
        )
    }
}

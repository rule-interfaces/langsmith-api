public import Coder
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1 {
    public struct Webhook: Sendable {
        package let contract: LangSmithContracts.API
        package let webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func webhook(_ webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Webhook { .init(contract: contract, webhookId: webhookId) }
}

extension LangSmith.Path.V1.Webhook {
    public func get() async throws(LangSmith.Failure) -> LangSmith.PromptWebhook { try await self.contract.v1.promptWebhooks.get(webhookId: self.webhookId) }

    public func update(
        includePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        excludePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        headers: JSON? = nil,
        triggers: [LangSmithContracts3.V1.PromptWebhooks.Request.Update.Triggers]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.PromptWebhook {
        try await self.contract.v1.promptWebhooks.update(
            webhookId: self.webhookId,
            LangSmithContracts3.V1.PromptWebhooks.Request.Update(includePrompts: includePrompts, excludePrompts: excludePrompts, url: url, headers: headers, triggers: triggers)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.promptWebhooks.delete(webhookId: self.webhookId) }
}

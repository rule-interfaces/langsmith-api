import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.PromptWebhooks {
    public struct Test: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.PromptWebhooks {
    public var test: LangSmith.Path.V1.PromptWebhooks.Test { .init(contract: contract) }
}

extension LangSmith.Path.V1.PromptWebhooks.Test {
    public func callAsFunction(webhook: LangSmith.PromptWebhookBase, payload: LangSmith.PromptWebhookPayload) async throws(LangSmith.Failure) -> [String: String] {
        try await self.contract.v1.promptWebhooks.test(LangSmithContracts3.V1.PromptWebhooks.Test.RequestValues.CallAsFunction(webhook: webhook, payload: payload))
    }
}

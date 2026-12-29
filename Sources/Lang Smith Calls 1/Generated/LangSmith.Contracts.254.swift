public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.Prompts {
    public struct InvokePrompt: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Prompts {
    public var invokePrompt: LangSmith.Path.V1.Prompts.InvokePrompt { .init(contract: contract) }
}

extension LangSmith.Path.V1.Prompts.InvokePrompt {
    public func callAsFunction(messages: [[JSON]], templateFormat: String, inputs: JSON) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.prompts.invokePrompt(LangSmithContracts3.V1.Prompts.InvokePrompt.RequestValues.CallAsFunction(messages: messages, templateFormat: templateFormat, inputs: inputs))
    }
}

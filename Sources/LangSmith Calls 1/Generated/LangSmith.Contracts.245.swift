public import JSON
import LangSmith_Contracts_2
public import LangSmith_Types

extension LangSmith.Path.V1.Ace {
    public struct Execute: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Ace {
    public var execute: LangSmith.Path.V1.Ace.Execute { .init(contract: contract) }
}

extension LangSmith.Path.V1.Ace.Execute {
    public func create(args: [JSON], code: String, language: String) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.ace.execute.create(LangSmithContracts2.V1.Ace.Execute.Request.Create(args: args, code: code, language: language))
    }
}

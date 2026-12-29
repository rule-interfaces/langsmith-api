import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Examples {
    public struct Validate: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Examples {
    public var validate: LangSmith.Path.V1.Examples.Validate { .init(contract: contract) }
}

extension LangSmith.Path.V1.Examples.Validate {
    public func callAsFunction() async throws(LangSmith.Failure) -> LangSmith.ExampleValidationResult { try await self.contract.v1.examples.validate() }
}

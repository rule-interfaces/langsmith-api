import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Examples.Validate {
    public struct Bulk: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Examples.Validate {
    public var bulk: LangSmith.Path.V1.Examples.Validate.Bulk { .init(contract: contract) }
}

extension LangSmith.Path.V1.Examples.Validate.Bulk {
    public func create() async throws(LangSmith.Failure) -> [LangSmith.ExampleValidationResult] { try await self.contract.v1.examples.validate.bulk.create() }
}

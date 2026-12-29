import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Platform.Datasets.Examples {
    public struct Delete: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Datasets.Examples {
    public var delete: LangSmith.Path.V1.Platform.Datasets.Examples.Delete { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Datasets.Examples.Delete {
    public func callAsFunction(exampleIds: [String], hardDelete: Bool) async throws(LangSmith.Failure) -> LangSmith.ExamplesExamplesDeletedResponse {
        try await self.contract.v1.platform.datasets.examples.delete(
            LangSmithContracts4.V1.Platform.Datasets.Examples.Delete.RequestValues.CallAsFunction(exampleIds: exampleIds, hardDelete: hardDelete)
        )
    }
}

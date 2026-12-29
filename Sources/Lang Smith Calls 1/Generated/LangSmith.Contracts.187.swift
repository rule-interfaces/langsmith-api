public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Examples {
    public struct Bulk: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Examples {
    public var bulk: LangSmith.Path.V1.Examples.Bulk { .init(contract: contract) }
}

extension LangSmith.Path.V1.Examples.Bulk {
    public func create(_ request: [LangSmithContracts2.V1.Examples.Bulk.Request.CreateBody]) async throws(LangSmith.Failure) -> [LangSmith.Example] {
        try await self.contract.v1.examples.bulk.create(request)
    }

    public func update(_ request: [LangSmith.ExampleUpdateWithID]) async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.examples.bulk.update(request) }
}

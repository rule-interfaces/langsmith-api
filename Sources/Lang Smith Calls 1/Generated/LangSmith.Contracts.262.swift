public import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.Charts {
    public struct Create: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Charts {
    public var create: LangSmith.Path.V1.Charts.Create { .init(contract: contract) }
}

extension LangSmith.Path.V1.Charts.Create {
    public func create(
        _ query: LangSmithContracts3.V1.Charts.Create.Request.CreateQuery,
        _ request: LangSmithContracts3.V1.Charts.Create.Request.CreateBody
    ) async throws(LangSmith.Failure) -> LangSmithContracts3.V1.Charts.Create.Reply.Create {
        try await self.contract.v1.charts.create.create(query, request)
    }
}

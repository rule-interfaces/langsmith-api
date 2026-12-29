public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandbox.Commands {
    public struct Query: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox.Commands {
    public var query: LangSmith.Path.V2.Sandbox.Commands.Query { .init(contract: contract, sandboxId: sandboxId) }
}

extension LangSmith.Path.V2.Sandbox.Commands.Query {
    public func callAsFunction(
        cursor: String? = nil,
        filters: LangSmith.SandboxapiCommandHistoryFilters? = nil,
        pageSize: Int64? = nil,
        since: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxapiCommandHistoryQueryResponse {
        try await self.contract.v2.sandboxes.commands.query(
            sandboxId: self.sandboxId,
            LangSmithContracts.API.V2.Sandboxes.Commands.Query.RequestValues.CallAsFunction(cursor: cursor, filters: filters, pageSize: pageSize, since: since)
        )
    }
}

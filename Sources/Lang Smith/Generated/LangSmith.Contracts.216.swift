public import HTTP
public import HTTP_Router_Stream
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sql {
    public struct Query: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Sql {
    public var query: LangSmith.Path.V2.Sql.Query { .init(contract: contract) }
}

extension LangSmith.Path.V2.Sql.Query {
    public func callAsFunction(
        _ query: LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunctionQuery,
        _ request: LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunction
    ) async throws(LangSmith.Failure) -> LangSmith.SqlqueryQueryResponse {
        try await self.contract.v2.sql.query(query, request)
    }

    public func stream(
        _ query: LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunctionQuery,
        _ request: LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunction
    ) async throws(LangSmith.Failure) -> HTTP.Stream<LangSmith.SharedSSEEvent, LangSmith.Failure> {
        try await self.contract.v2.sql.query.stream(query, request)
    }
}

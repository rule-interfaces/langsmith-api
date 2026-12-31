public import Coder
public import HTTP
public import HTTP_Router_Interface
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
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
    public func callAsFunction(projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], query: String, schemaOnly: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.SqlqueryQueryResponse {
        try await self.contract.v2.sql.query(
            LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunctionQuery(schemaOnly: schemaOnly),
            LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunction(projectIds: projectIds, query: query)
        )
    }

    public func stream(
        projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        query: String,
        schemaOnly: Bool? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Stream<LangSmith.SharedSSEEvent, LangSmith.Failure> {
        try await self.contract.v2.sql.query.stream(
            LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunctionQuery(schemaOnly: schemaOnly),
            LangSmithContracts.API.V2.Sql.Query.RequestValues.CallAsFunction(projectIds: projectIds, query: query)
        )
    }
}

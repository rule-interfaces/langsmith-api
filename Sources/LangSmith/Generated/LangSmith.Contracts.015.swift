public import HTTP
public import HTTP_Router_Reply
public import LangSmith_Calls_1
public import LangSmith_Contracts_4
public import LangSmith_Types
public import LangSmith_Types_1
public import LangSmith_Types_2

extension LangSmith.Path.V1.Platform {
    public struct TracingViews: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var tracingViews: LangSmith.Path.V1.Platform.TracingViews { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.TracingViews {
    public func list(agentId: String? = nil, pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.CustomviewsListTracingViewsResponse {
        try await self.contract.v1.platform.tracingViews.list(LangSmithContracts4.V1.Platform.TracingViews.Request.ListQuery(agentId: agentId, pageSize: pageSize, cursor: cursor))
    }

    public func create(compiled: String, name: String, source: String, agentId: String? = nil, runtimeVersion: Int64? = nil) async throws(LangSmith.Failure) -> LangSmith.CustomviewsTracingView {
        try await self.contract.v1.platform.tracingViews.create(
            LangSmithContracts4.V1.Platform.TracingViews.Request.Create(compiled: compiled, name: name, source: source, agentId: agentId, runtimeVersion: runtimeVersion)
        ).body
    }

    public func createReply(
        compiled: String,
        name: String,
        source: String,
        agentId: String? = nil,
        runtimeVersion: Int64? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.TracingViews.Reply.CreateHeaders, LangSmith.CustomviewsTracingView> {
        try await self.contract.v1.platform.tracingViews.create(
            LangSmithContracts4.V1.Platform.TracingViews.Request.Create(compiled: compiled, name: name, source: source, agentId: agentId, runtimeVersion: runtimeVersion)
        )
    }
}

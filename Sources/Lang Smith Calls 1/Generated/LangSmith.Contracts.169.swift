public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs.Current {
    public struct TracingKeys: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var tracingKeys: LangSmith.Path.V1.Orgs.Current.TracingKeys { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.TracingKeys {
    public func list(
        workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.TracingKeyListResponse {
        try await self.contract.v1.orgs.current.tracingKeys.list(LangSmithContracts1.V1.Orgs.Current.TracingKeys.Request.ListQuery(workspaceIds: workspaceIds, pageSize: pageSize, cursor: cursor))
    }

    public func create(
        workspaces: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        description: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.APIKeyCreateResponse {
        try await self.contract.v1.orgs.current.tracingKeys.create(
            LangSmithContracts1.V1.Orgs.Current.TracingKeys.Request.Create(workspaces: workspaces, description: description, expiresAt: expiresAt)
        ).body
    }

    public func createReply(
        workspaces: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        description: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts1.V1.Orgs.Current.TracingKeys.Reply.CreateHeaders, LangSmith.APIKeyCreateResponse> {
        try await self.contract.v1.orgs.current.tracingKeys.create(
            LangSmithContracts1.V1.Orgs.Current.TracingKeys.Request.Create(workspaces: workspaces, description: description, expiresAt: expiresAt)
        )
    }
}

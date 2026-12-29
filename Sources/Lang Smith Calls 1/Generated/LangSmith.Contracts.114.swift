public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Workspaces.Current {
    public struct Shared: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current {
    public var shared: LangSmith.Path.V1.Workspaces.Current.Shared { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.Shared {
    public func get(limit: Int64? = nil, offset: Int64? = nil) async throws(LangSmith.Failure) -> LangSmith.TenantShareTokensResponse {
        try await self.contract.v1.workspaces.current.shared.get(LangSmithContracts1.V1.Workspaces.Current.Shared.Request.GetQuery(limit: limit, offset: offset))
    }

    public func delete(shareTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, unshareAll: Bool? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.workspaces.current.shared.delete(LangSmithContracts1.V1.Workspaces.Current.Shared.Request.Delete(shareTokens: shareTokens, unshareAll: unshareAll))
    }
}

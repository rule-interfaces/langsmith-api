public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Workspaces.Current {
    public struct Stats: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current {
    public var stats: LangSmith.Path.V1.Workspaces.Current.Stats { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.Stats {
    public func get(tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) async throws(LangSmith.Failure) -> LangSmith.TenantStats {
        try await self.contract.v1.workspaces.current.stats.get(LangSmithContracts1.V1.Workspaces.Current.Stats.Request.GetQuery(tagValueId: tagValueId))
    }
}

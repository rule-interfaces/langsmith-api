public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs.Current.Billing.GranularUsage {
    public struct Export: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current.Billing.GranularUsage {
    public var export: LangSmith.Path.V1.Orgs.Current.Billing.GranularUsage.Export { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Billing.GranularUsage.Export {
    public func get(
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        groupBy: LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery.GroupBy? = nil,
        kind: LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery.Kind? = nil,
        traceTier: LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery.TraceTier? = nil
    ) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.orgs.current.billing.granularUsage.export.get(
            LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery(
                startTime: startTime,
                endTime: endTime,
                workspaceIds: workspaceIds,
                groupBy: groupBy,
                kind: kind,
                traceTier: traceTier
            )
        )
    }
}

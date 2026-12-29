public import Coder
public import IETF_RFC_3339
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs.Current.Billing {
    public struct Usage: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current.Billing {
    public var usage: LangSmith.Path.V1.Orgs.Current.Billing.Usage { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Billing.Usage {
    public func list(
        startingOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endingBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        onCurrentPlan: Bool? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.OrgUsage] {
        try await self.contract.v1.orgs.current.billing.usage.list(
            LangSmithContracts1.V1.Orgs.Current.Billing.Usage.Request.ListQuery(startingOn: startingOn, endingBefore: endingBefore, onCurrentPlan: onCurrentPlan)
        )
    }
}

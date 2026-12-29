public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct UsageLimits: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var usageLimits: LangSmith.Path.V1.UsageLimits { .init(contract: contract) }
}

extension LangSmith.Path.V1.UsageLimits {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.UsageLimit] { try await self.contract.v1.usageLimits.list() }

    public func replace(
        limitType: LangSmithContracts3.V1.UsageLimits.Request.Replace.LimitType,
        limitValue: Int64,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        scope: LangSmithContracts3.V1.UsageLimits.Request.Replace.Scope? = nil,
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.UsageLimit {
        try await self.contract.v1.usageLimits.replace(
            LangSmithContracts3.V1.UsageLimits.Request.Replace(limitType: limitType, limitValue: limitValue, id: id, scope: scope, sessionId: sessionId, identityId: identityId)
        )
    }
}

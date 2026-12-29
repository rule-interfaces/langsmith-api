public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct UsageLimit: Sendable {
        package let contract: LangSmithContracts.API
        package let usageLimitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func usageLimit(_ usageLimitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.UsageLimit { .init(contract: contract, usageLimitId: usageLimitId) }
}

extension LangSmith.Path.V1.UsageLimit {
    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.usageLimits.delete(usageLimitId: self.usageLimitId) }
}

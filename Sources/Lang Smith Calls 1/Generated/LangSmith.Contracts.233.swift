public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Public.Datasets {
    public struct SessionsBulk: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Public.Datasets {
    public var sessionsBulk: LangSmith.Path.V1.Public.Datasets.SessionsBulk { .init(contract: contract) }
}

extension LangSmith.Path.V1.Public.Datasets.SessionsBulk {
    public func list(shareTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(LangSmith.Failure) -> [LangSmith.TracerSession] {
        try await self.contract.v1.`public`.datasets.sessionsBulk.list(LangSmithContracts2.V1.Public.Datasets.SessionsBulk.Request.ListQuery(shareTokens: shareTokens))
    }
}

public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.ShareToken {
    public struct Examples: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ShareToken {
    public var examples: LangSmith.Path.V1.ShareToken.Examples { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V1.ShareToken.Examples {
    public func list(
        id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        asOf: LangSmithContracts2.V1.Public.Examples.Request.ListQuery.AsOf? = nil,
        metadata: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        select: [LangSmithContracts2.V1.Public.Examples.Request.ListQuery.Select]? = nil,
        filter: String? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.Example] {
        try await self.contract.v1.`public`.examples.list(
            shareToken: self.shareToken,
            LangSmithContracts2.V1.Public.Examples.Request.ListQuery(id: id, asOf: asOf, metadata: metadata, offset: offset, limit: limit, select: select, filter: filter)
        )
    }
}

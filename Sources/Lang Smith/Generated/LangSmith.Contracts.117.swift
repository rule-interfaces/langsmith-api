public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.ShareToken.Examples {
    public struct Count: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ShareToken.Examples {
    public var count: LangSmith.Path.V1.ShareToken.Examples.Count { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V1.ShareToken.Examples.Count {
    public func get(
        id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        asOf: LangSmithContracts2.V1.Public.Examples.Count.Request.GetQuery.AsOf? = nil,
        metadata: String? = nil,
        filter: String? = nil
    ) async throws(LangSmith.Failure) -> Int64 {
        try await self.contract.v1.`public`.examples.count.get(
            shareToken: self.shareToken,
            LangSmithContracts2.V1.Public.Examples.Count.Request.GetQuery(id: id, asOf: asOf, metadata: metadata, filter: filter)
        )
    }
}

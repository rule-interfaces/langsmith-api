public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Examples {
    public struct Count: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Examples {
    public var count: LangSmith.Path.V1.Examples.Count { .init(contract: contract) }
}

extension LangSmith.Path.V1.Examples.Count {
    public func get(
        id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        asOf: LangSmithContracts2.V1.Examples.Count.Request.GetQuery.AsOf? = nil,
        metadata: String? = nil,
        fullTextContains: [String]? = nil,
        splits: [String]? = nil,
        dataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filter: String? = nil
    ) async throws(LangSmith.Failure) -> Int64 {
        try await self.contract.v1.examples.count.get(
            LangSmithContracts2.V1.Examples.Count.Request.GetQuery(id: id, asOf: asOf, metadata: metadata, fullTextContains: fullTextContains, splits: splits, dataset: dataset, filter: filter)
        )
    }
}

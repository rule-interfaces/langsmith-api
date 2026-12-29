public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Dataset {
    public struct Splits: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Dataset {
    public var splits: LangSmith.Path.V1.Dataset.Splits { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V1.Dataset.Splits {
    public func list(asOf: LangSmithContracts2.V1.Datasets.Splits.Request.ListQuery.AsOf? = nil) async throws(LangSmith.Failure) -> [String] {
        try await self.contract.v1.datasets.splits.list(datasetId: self.datasetId, LangSmithContracts2.V1.Datasets.Splits.Request.ListQuery(asOf: asOf))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(splitName: String, examples: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], remove: Bool? = nil) async throws(LangSmith.Failure) -> [Coder::Coder.Text<IETF.RFC.`9562`.UUID>] {
        try await self.contract.v1.datasets.splits.replace(datasetId: self.datasetId, LangSmithContracts2.V1.Datasets.Splits.Request.Replace(splitName: splitName, examples: examples, remove: remove))
    }
}

public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Datasets {
    public struct Clone: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Datasets {
    public var clone: LangSmith.Path.V1.Datasets.Clone { .init(contract: contract) }
}

extension LangSmith.Path.V1.Datasets.Clone {
    public func callAsFunction(
        targetDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        sourceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        asOf: LangSmithContracts2.V1.Datasets.Clone.RequestValues.CallAsFunction.AsOf? = nil,
        examples: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        split: LangSmithContracts2.V1.Datasets.Clone.RequestValues.CallAsFunction.Split? = nil,
        tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(LangSmith.Failure) -> [JSON] {
        try await self.contract.v1.datasets.clone(
            LangSmithContracts2.V1.Datasets.Clone.RequestValues.CallAsFunction(
                targetDatasetId: targetDatasetId,
                sourceDatasetId: sourceDatasetId,
                asOf: asOf,
                examples: examples,
                split: split,
                tagValueIds: tagValueIds
            )
        )
    }
}

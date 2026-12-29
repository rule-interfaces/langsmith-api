public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Dataset {
    public struct Versions: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Dataset {
    public var versions: LangSmith.Path.V1.Dataset.Versions { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V1.Dataset.Versions {
    public func list(
        search: String? = nil,
        example: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.DatasetVersion] {
        try await self.contract.v1.datasets.versions.list(
            datasetId: self.datasetId,
            LangSmithContracts2.V1.Datasets.Versions.Request.ListQuery(search: search, example: example, limit: limit, offset: offset)
        )
    }
}

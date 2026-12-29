public import Byte
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Dataset {
    public struct Jsonl: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Dataset {
    public var jsonl: LangSmith.Path.V1.Dataset.Jsonl { .init(contract: contract, datasetId: datasetId) }
}

extension LangSmith.Path.V1.Dataset.Jsonl {
    public func get(asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(LangSmith.Failure) -> [Byte] {
        try await self.contract.v1.datasets.jsonl.get(datasetId: self.datasetId, LangSmithContracts2.V1.Datasets.Jsonl.Request.GetQuery(asOf: asOf))
    }
}

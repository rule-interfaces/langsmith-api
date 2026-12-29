public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1 {
    public struct Example: Sendable {
        package let contract: LangSmithContracts.API
        package let exampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func example(_ exampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Example { .init(contract: contract, exampleId: exampleId) }
}

extension LangSmith.Path.V1.Example {
    public func get(asOf: LangSmithContracts2.V1.Examples.Request.GetQuery.AsOf? = nil, dataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(LangSmith.Failure) -> LangSmith.Example {
        try await self.contract.v1.examples.get(exampleId: self.exampleId, LangSmithContracts2.V1.Examples.Request.GetQuery(asOf: asOf, dataset: dataset))
    }

    public func update(
        datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        inputs: JSON? = nil,
        outputs: JSON? = nil,
        attachmentsOperations: LangSmith.AttachmentsOperations? = nil,
        metadata: JSON? = nil,
        split: LangSmithContracts2.V1.Examples.Request.Update.Split? = nil,
        overwrite: Bool? = nil
    ) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.examples.update(
            exampleId: self.exampleId,
            LangSmithContracts2.V1.Examples.Request.Update(
                datasetId: datasetId,
                inputs: inputs,
                outputs: outputs,
                attachmentsOperations: attachmentsOperations,
                metadata: metadata,
                split: split,
                overwrite: overwrite
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.examples.delete(exampleId: self.exampleId) }
}

public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1 {
    public struct Examples: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var examples: LangSmith.Path.V1.Examples { .init(contract: contract) }
}

extension LangSmith.Path.V1.Examples {
    public func list(
        id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        asOf: LangSmithContracts2.V1.Examples.Request.ListQuery.AsOf? = nil,
        metadata: String? = nil,
        fullTextContains: [String]? = nil,
        splits: [String]? = nil,
        dataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        order: LangSmithContracts2.V1.Examples.Request.ListQuery.Order? = nil,
        randomSeed: Double? = nil,
        select: [LangSmithContracts2.V1.Examples.Request.ListQuery.Select]? = nil,
        excludeDefaultFields: Bool? = nil,
        descending: Bool? = nil,
        filter: String? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.Example] {
        try await self.contract.v1.examples.list(
            LangSmithContracts2.V1.Examples.Request.ListQuery(
                id: id,
                asOf: asOf,
                metadata: metadata,
                fullTextContains: fullTextContains,
                splits: splits,
                dataset: dataset,
                offset: offset,
                limit: limit,
                order: order,
                randomSeed: randomSeed,
                select: select,
                excludeDefaultFields: excludeDefaultFields,
                descending: descending,
                filter: filter
            )
        )
    }

    public func create(
        datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        outputs: JSON? = nil,
        sourceRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sourceSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sourceRunStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sourceTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        metadata: JSON? = nil,
        inputs: JSON? = nil,
        split: LangSmithContracts2.V1.Examples.Request.Create.Split? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        useSourceRunIo: Bool? = nil,
        useSourceRunAttachments: [String]? = nil,
        useLegacyMessageFormat: Bool? = nil,
        createdAt: String? = nil,
        referenceOutputs: JSON? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.Example {
        try await self.contract.v1.examples.create(
            LangSmithContracts2.V1.Examples.Request.Create(
                datasetId: datasetId,
                outputs: outputs,
                sourceRunId: sourceRunId,
                sourceSessionId: sourceSessionId,
                sourceRunStartTime: sourceRunStartTime,
                sourceTraceId: sourceTraceId,
                metadata: metadata,
                inputs: inputs,
                split: split,
                id: id,
                useSourceRunIo: useSourceRunIo,
                useSourceRunAttachments: useSourceRunAttachments,
                useLegacyMessageFormat: useLegacyMessageFormat,
                createdAt: createdAt,
                referenceOutputs: referenceOutputs
            )
        )
    }

    public func delete(exampleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.examples.delete(LangSmithContracts2.V1.Examples.Request.DeleteQuery(exampleIds: exampleIds))
    }
}

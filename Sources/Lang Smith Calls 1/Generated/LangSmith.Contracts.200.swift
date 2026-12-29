public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Runs: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var runs: LangSmith.Path.V1.Runs { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs {
    public func create(
        address: String? = nil,
        dottedOrder: String? = nil,
        endTime: String? = nil,
        error: String? = nil,
        events: [JSON]? = nil,
        extra: JSON? = nil,
        id: String? = nil,
        inputAttachments: JSON? = nil,
        inputs: JSON? = nil,
        name: String? = nil,
        outputAttachments: JSON? = nil,
        outputs: JSON? = nil,
        parentRunId: String? = nil,
        referenceExampleId: String? = nil,
        runType: LangSmithContracts2.V1.Runs.Request.Create.RunType? = nil,
        serialized: JSON? = nil,
        sessionId: String? = nil,
        sessionName: String? = nil,
        startTime: String? = nil,
        status: String? = nil,
        tags: [String]? = nil,
        traceId: String? = nil
    ) async throws(LangSmith.Failure) -> [String: String] {
        try await self.contract.v1.runs.create(
            LangSmithContracts2.V1.Runs.Request.Create(
                address: address,
                dottedOrder: dottedOrder,
                endTime: endTime,
                error: error,
                events: events,
                extra: extra,
                id: id,
                inputAttachments: inputAttachments,
                inputs: inputs,
                name: name,
                outputAttachments: outputAttachments,
                outputs: outputs,
                parentRunId: parentRunId,
                referenceExampleId: referenceExampleId,
                runType: runType,
                serialized: serialized,
                sessionId: sessionId,
                sessionName: sessionName,
                startTime: startTime,
                status: status,
                tags: tags,
                traceId: traceId
            )
        )
    }
}

public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Runs {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Runs {
    public func callAsFunction(_ runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Runs.Item { .init(contract: contract, runId: runId) }
}

extension LangSmith.Path.V1.Runs.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        excludeS3StoredAttributes: Bool? = nil,
        excludeSerialized: Bool? = nil,
        includeMessages: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.Run {
        try await self.contract.v1.runs.get(
            runId: self.runId,
            LangSmithContracts2.V1.Runs.Request.GetQuery(
                sessionId: sessionId,
                startTime: startTime,
                excludeS3StoredAttributes: excludeS3StoredAttributes,
                excludeSerialized: excludeSerialized,
                includeMessages: includeMessages
            )
        )
    }

    public func update(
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
        runType: LangSmithContracts2.V1.Runs.Request.Update.RunType? = nil,
        serialized: JSON? = nil,
        sessionId: String? = nil,
        sessionName: String? = nil,
        startTime: String? = nil,
        status: String? = nil,
        tags: [String]? = nil,
        traceId: String? = nil
    ) async throws(LangSmith.Failure) -> [String: String] {
        try await self.contract.v1.runs.update(
            runId: self.runId,
            LangSmithContracts2.V1.Runs.Request.Update(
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

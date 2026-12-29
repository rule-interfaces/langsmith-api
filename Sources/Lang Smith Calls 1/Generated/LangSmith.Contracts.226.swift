public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct Feedback: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var feedback: LangSmith.Path.V1.Feedback { .init(contract: contract) }
}

extension LangSmith.Path.V1.Feedback {
    public func list(
        run: LangSmithContracts2.V1.Feedback.Request.ListQuery.Run? = nil,
        key: [String]? = nil,
        session: LangSmithContracts2.V1.Feedback.Request.ListQuery.Session? = nil,
        source: [LangSmithContracts2.V1.Feedback.Request.ListQuery.Source]? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        user: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        hasComment: Bool? = nil,
        hasScore: Bool? = nil,
        level: LangSmithContracts2.V1.Feedback.Request.ListQuery.Level? = nil,
        maxCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        feedbackThreadId: String? = nil,
        includeUserNames: Bool? = nil,
        comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.Feedback] {
        try await self.contract.v1.feedback.list(
            LangSmithContracts2.V1.Feedback.Request.ListQuery(
                run: run,
                key: key,
                session: session,
                source: source,
                limit: limit,
                offset: offset,
                user: user,
                hasComment: hasComment,
                hasScore: hasScore,
                level: level,
                maxCreatedAt: maxCreatedAt,
                minCreatedAt: minCreatedAt,
                feedbackThreadId: feedbackThreadId,
                includeUserNames: includeUserNames,
                comparativeExperimentId: comparativeExperimentId
            )
        )
    }

    public func create(
        key: String,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        score: LangSmithContracts2.V1.Feedback.Request.Create.Score? = nil,
        value: LangSmithContracts2.V1.Feedback.Request.Create.Value? = nil,
        comment: String? = nil,
        correction: LangSmithContracts2.V1.Feedback.Request.Create.Correction? = nil,
        feedbackGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        address: String? = nil,
        traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        feedbackThreadId: String? = nil,
        extendTraceRetention: Bool? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        feedbackSource: LangSmithContracts2.V1.Feedback.Request.Create.FeedbackSource? = nil,
        feedbackConfig: LangSmith.FeedbackConfig? = nil,
        feedbackConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        error: Bool? = nil,
        extra: JSON? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.Feedback {
        try await self.contract.v1.feedback.create(
            LangSmithContracts2.V1.Feedback.Request.Create(
                key: key,
                createdAt: createdAt,
                modifiedAt: modifiedAt,
                score: score,
                value: value,
                comment: comment,
                correction: correction,
                feedbackGroupId: feedbackGroupId,
                comparativeExperimentId: comparativeExperimentId,
                runId: runId,
                sessionId: sessionId,
                address: address,
                traceId: traceId,
                startTime: startTime,
                feedbackThreadId: feedbackThreadId,
                extendTraceRetention: extendTraceRetention,
                id: id,
                feedbackSource: feedbackSource,
                feedbackConfig: feedbackConfig,
                feedbackConfigId: feedbackConfigId,
                error: error,
                extra: extra
            )
        )
    }
}

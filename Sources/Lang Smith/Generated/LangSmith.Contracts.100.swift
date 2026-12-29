public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct FeedbackStep: Sendable {
        package let contract: LangSmithContracts.API
        package let feedbackId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func feedback(_ feedbackId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.FeedbackStep { .init(contract: contract, feedbackId: feedbackId) }
}

extension LangSmith.Path.V1.FeedbackStep {
    public func get(includeUserNames: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.Feedback {
        try await self.contract.v1.feedback.get(feedbackId: self.feedbackId, LangSmithContracts2.V1.Feedback.Request.GetQuery(includeUserNames: includeUserNames))
    }

    public func update(
        score: LangSmithContracts2.V1.Feedback.Request.Update.Score? = nil,
        value: LangSmithContracts2.V1.Feedback.Request.Update.Value? = nil,
        comment: String? = nil,
        correction: LangSmithContracts2.V1.Feedback.Request.Update.Correction? = nil,
        feedbackConfig: LangSmith.FeedbackConfig? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.Feedback {
        try await self.contract.v1.feedback.update(
            feedbackId: self.feedbackId,
            LangSmithContracts2.V1.Feedback.Request.Update(score: score, value: value, comment: comment, correction: correction, feedbackConfig: feedbackConfig)
        )
    }

    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.feedback.delete(feedbackId: self.feedbackId) }
}

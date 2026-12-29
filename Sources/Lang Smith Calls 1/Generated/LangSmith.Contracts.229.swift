public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Feedback {
    public struct FeedbackFormula: Sendable {
        package let contract: LangSmithContracts.API
        package let feedbackFormulaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Feedback {
    public func feedbackFormula(_ feedbackFormulaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Feedback.FeedbackFormula {
        .init(contract: contract, feedbackFormulaId: feedbackFormulaId)
    }
}

extension LangSmith.Path.V1.Feedback.FeedbackFormula {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(LangSmith.Failure) -> LangSmith.FeedbackFormula { try await self.contract.v1.feedback.formulas.get(feedbackFormulaId: self.feedbackFormulaId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        feedbackKey: String,
        aggregationType: LangSmithContracts2.V1.Feedback.Formulas.Request.Replace.AggregationType,
        formulaParts: [LangSmith.FeedbackFormulaWeightedVariable]
    ) async throws(LangSmith.Failure) -> LangSmith.FeedbackFormula {
        try await self.contract.v1.feedback.formulas.replace(
            feedbackFormulaId: self.feedbackFormulaId,
            LangSmithContracts2.V1.Feedback.Formulas.Request.Replace(feedbackKey: feedbackKey, aggregationType: aggregationType, formulaParts: formulaParts)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.feedback.formulas.delete(feedbackFormulaId: self.feedbackFormulaId) }
}

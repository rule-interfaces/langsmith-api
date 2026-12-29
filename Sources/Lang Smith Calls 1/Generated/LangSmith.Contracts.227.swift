public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Feedback {
    public struct Formulas: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Feedback {
    public var formulas: LangSmith.Path.V1.Feedback.Formulas { .init(contract: contract) }
}

extension LangSmith.Path.V1.Feedback.Formulas {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.FeedbackFormula] {
        try await self.contract.v1.feedback.formulas.list(LangSmithContracts2.V1.Feedback.Formulas.Request.ListQuery(datasetId: datasetId, sessionId: sessionId, limit: limit, offset: offset))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        feedbackKey: String,
        aggregationType: LangSmithContracts2.V1.Feedback.Formulas.Request.Create.AggregationType,
        formulaParts: [LangSmith.FeedbackFormulaWeightedVariable],
        datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.FeedbackFormula {
        try await self.contract.v1.feedback.formulas.create(
            LangSmithContracts2.V1.Feedback.Formulas.Request.Create(feedbackKey: feedbackKey, aggregationType: aggregationType, formulaParts: formulaParts, datasetId: datasetId, sessionId: sessionId)
        )
    }
}

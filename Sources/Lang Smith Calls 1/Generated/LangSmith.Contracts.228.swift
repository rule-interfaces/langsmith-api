public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Feedback {
    public struct Tokens: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Feedback {
    public var tokens: LangSmith.Path.V1.Feedback.Tokens { .init(contract: contract) }
}

extension LangSmith.Path.V1.Feedback.Tokens {
    public func list(runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> [LangSmith.FeedbackIngestToken] {
        try await self.contract.v1.feedback.tokens.list(LangSmithContracts2.V1.Feedback.Tokens.Request.ListQuery(runId: runId))
    }

    public func create(_ request: LangSmithContracts2.V1.Feedback.Tokens.Request.CreateRequestBody) async throws(LangSmith.Failure) -> LangSmithContracts2.V1.Feedback.Tokens.Reply.CreateRequest {
        try await self.contract.v1.feedback.tokens.create(request)
    }
}

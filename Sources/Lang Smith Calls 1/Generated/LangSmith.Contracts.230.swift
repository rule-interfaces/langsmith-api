public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Feedback {
    public struct Token: Sendable {
        package let contract: LangSmithContracts.API
        package let token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Feedback {
    public func token(_ token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Feedback.Token { .init(contract: contract, token: token) }
}

extension LangSmith.Path.V1.Feedback.Token {
    public func get(
        score: LangSmithContracts2.V1.Feedback.Tokens.Request.GetQuery.Score? = nil,
        extendTraceRetention: Bool? = nil,
        value: LangSmithContracts2.V1.Feedback.Tokens.Request.GetQuery.Value? = nil,
        comment: String? = nil,
        correction: String? = nil
    ) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.feedback.tokens.get(
            token: self.token,
            LangSmithContracts2.V1.Feedback.Tokens.Request.GetQuery(score: score, extendTraceRetention: extendTraceRetention, value: value, comment: comment, correction: correction)
        )
    }

    public func create(
        score: LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken.Score? = nil,
        extendTraceRetention: Bool? = nil,
        value: LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken.Value? = nil,
        comment: String? = nil,
        correction: LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken.Correction? = nil,
        metadata: JSON? = nil
    ) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.feedback.tokens.create(
            token: self.token,
            LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken(
                score: score,
                extendTraceRetention: extendTraceRetention,
                value: value,
                comment: comment,
                correction: correction,
                metadata: metadata
            )
        )
    }
}

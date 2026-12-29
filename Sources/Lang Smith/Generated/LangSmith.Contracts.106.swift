public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.ShareToken {
    public struct Feedbacks: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ShareToken {
    public var feedbacks: LangSmith.Path.V1.ShareToken.Feedbacks { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V1.ShareToken.Feedbacks {
    public func list(
        run: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        key: [String]? = nil,
        session: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        source: [LangSmithContracts2.V1.Public.Feedbacks.Request.ListQuery.Source]? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        user: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        hasComment: Bool? = nil,
        hasScore: Bool? = nil,
        level: LangSmithContracts2.V1.Public.Feedbacks.Request.ListQuery.Level? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.Feedback] {
        try await self.contract.v1.`public`.feedbacks.list(
            shareToken: self.shareToken,
            LangSmithContracts2.V1.Public.Feedbacks.Request.ListQuery(
                run: run,
                key: key,
                session: session,
                source: source,
                limit: limit,
                offset: offset,
                user: user,
                hasComment: hasComment,
                hasScore: hasScore,
                level: level
            )
        )
    }
}

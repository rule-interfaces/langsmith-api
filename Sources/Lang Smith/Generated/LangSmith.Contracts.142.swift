public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct ParentComment: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
        package let parentCommentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func parentComment(_ owner: String, _ repo: String, _ parentCommentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.ParentComment {
        .init(contract: contract, owner: owner, repo: repo, parentCommentId: parentCommentId)
    }
}

extension LangSmith.Path.V1.ParentComment {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(LangSmith.Failure) -> LangSmith.ListCommentsResponse {
        try await self.contract.v1.comments.list(
            owner: self.owner,
            repo: self.repo,
            parentCommentId: self.parentCommentId,
            LangSmithContracts3.V1.Comments.Request.ListOwnerRepoParentCommentIdQuery(limit: limit, offset: offset)
        )
    }

    public func create(content: String) async throws(LangSmith.Failure) -> LangSmith.Comment {
        try await self.contract.v1.comments.create(
            owner: self.owner,
            repo: self.repo,
            parentCommentId: self.parentCommentId,
            LangSmithContracts3.V1.Comments.Request.CreateOwnerRepoParentCommentId(content: content)
        )
    }
}

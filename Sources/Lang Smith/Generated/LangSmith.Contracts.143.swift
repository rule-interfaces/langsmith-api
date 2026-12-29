public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.ParentComment {
    public struct Like: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
        package let parentCommentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ParentComment {
    public var like: LangSmith.Path.V1.ParentComment.Like { .init(contract: contract, owner: owner, repo: repo, parentCommentId: parentCommentId) }
}

extension LangSmith.Path.V1.ParentComment.Like {
    public func callAsFunction() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.comments.like(owner: self.owner, repo: self.repo, parentCommentId: self.parentCommentId) }

    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.comments.like.delete(owner: self.owner, repo: self.repo, parentCommentId: self.parentCommentId) }
}

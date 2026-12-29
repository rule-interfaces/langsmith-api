public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Comments {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
    }
}

extension LangSmith.Path.V1.Comments {
    public func callAsFunction(_ owner: String, _ repo: String) -> LangSmith.Path.V1.Comments.Item { .init(contract: contract, owner: owner, repo: repo) }
}

extension LangSmith.Path.V1.Comments.Item {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(LangSmith.Failure) -> LangSmith.ListCommentsResponse {
        try await self.contract.v1.comments.list(owner: self.owner, repo: self.repo, LangSmithContracts3.V1.Comments.Request.ListOwnerRepoQuery(limit: limit, offset: offset))
    }

    public func create(content: String) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.comments.create(owner: self.owner, repo: self.repo, LangSmithContracts3.V1.Comments.Request.CreateOwnerRepoRequest(content: content))
    }
}

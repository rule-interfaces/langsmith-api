import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Likes {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
    }
}

extension LangSmith.Path.V1.Likes {
    public func callAsFunction(_ owner: String, _ repo: String) -> LangSmith.Path.V1.Likes.Item { .init(contract: contract, owner: owner, repo: repo) }
}

extension LangSmith.Path.V1.Likes.Item {
    public func create(like: Bool) async throws(LangSmith.Failure) -> LangSmith.LikeRepoResponse {
        try await self.contract.v1.likes.create(owner: self.owner, repo: self.repo, LangSmithContracts3.V1.Likes.Request.Create(like: like))
    }
}

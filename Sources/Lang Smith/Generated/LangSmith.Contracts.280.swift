public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.Repo.Tag {
    public struct History: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
        package let tagName: String
    }
}

extension LangSmith.Path.Repo.Tag {
    public var history: LangSmith.Path.Repo.Tag.History { .init(contract: contract, owner: owner, repo: repo, tagName: tagName) }
}

extension LangSmith.Path.Repo.Tag.History {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(LangSmith.Failure) -> LangSmith.TagTransitionsTagTransitionHistoryResponse {
        try await self.contract.repos.tags.history.list(
            owner: self.owner,
            repo: self.repo,
            tagName: self.tagName,
            LangSmithContracts.API.Repos.Tags.History.Request.ListQuery(limit: limit, offset: offset)
        )
    }
}

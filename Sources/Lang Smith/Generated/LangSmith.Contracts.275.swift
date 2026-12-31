public import Lang_Smith_Calls_1

extension LangSmith.Path.Repo {
    public struct Tags: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
    }
}

extension LangSmith.Path.Repo {
    public var tags: LangSmith.Path.Repo.Tags { .init(contract: contract, owner: owner, repo: repo) }
}

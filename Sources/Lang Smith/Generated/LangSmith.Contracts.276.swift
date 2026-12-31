public import Lang_Smith_Calls_1

extension LangSmith.Path.Repo {
    public struct Tag: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
        package let tagName: String
    }
}

extension LangSmith.Path.Repo {
    public func tag(_ tagName: String) -> LangSmith.Path.Repo.Tag { .init(contract: contract, owner: owner, repo: repo, tagName: tagName) }
}

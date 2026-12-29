public import Lang_Smith_Calls_1

extension LangSmith.Path {
    public struct Repo: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
    }
}

extension LangSmith.Path {
    public func repo(_ owner: String, _ repo: String) -> LangSmith.Path.Repo { .init(contract: contract, owner: owner, repo: repo) }
}

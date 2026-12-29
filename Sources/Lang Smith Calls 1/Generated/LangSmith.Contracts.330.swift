public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Hub {
    public struct Repo: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
    }
}

extension LangSmith.Path.V1.Platform.Hub {
    public func repo(_ owner: String, _ repo: String) -> LangSmith.Path.V1.Platform.Hub.Repo { .init(contract: contract, owner: owner, repo: repo) }
}

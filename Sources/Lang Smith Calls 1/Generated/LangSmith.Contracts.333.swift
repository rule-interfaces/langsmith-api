public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Hub.Repo {
    public struct Files: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
    }
}

extension LangSmith.Path.V1.Platform.Hub.Repo {
    public var files: LangSmith.Path.V1.Platform.Hub.Repo.Files { .init(contract: contract, owner: owner, repo: repo) }
}

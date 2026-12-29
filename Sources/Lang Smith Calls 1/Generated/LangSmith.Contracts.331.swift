public import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Hub.Repo {
    public struct Directories: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
    }
}

extension LangSmith.Path.V1.Platform.Hub.Repo {
    public var directories: LangSmith.Path.V1.Platform.Hub.Repo.Directories { .init(contract: contract, owner: owner, repo: repo) }
}

extension LangSmith.Path.V1.Platform.Hub.Repo.Directories {
    public func get(commit: String? = nil) async throws(LangSmith.Failure) -> LangSmith.DirectoryGetDirectoryResponse {
        try await self.contract.v1.platform.hub.repos.directories.get(owner: self.owner, repo: self.repo, LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Request.GetQuery(commit: commit))
    }

    public func delete(repoType: LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Request.DeleteQuery.RepoType? = nil) async throws(LangSmith.Failure) {
        try await self.contract.v1.platform.hub.repos.directories.delete(
            owner: self.owner,
            repo: self.repo,
            LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Request.DeleteQuery(repoType: repoType)
        )
    }
}

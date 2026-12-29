public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Hub.Repo.Directories {
    public struct Commits: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
    }
}

extension LangSmith.Path.V1.Platform.Hub.Repo.Directories {
    public var commits: LangSmith.Path.V1.Platform.Hub.Repo.Directories.Commits { .init(contract: contract, owner: owner, repo: repo) }
}

extension LangSmith.Path.V1.Platform.Hub.Repo.Directories.Commits {
    public func create(
        files: [String: LangSmith.DirectoryDirectoryEntryInput]? = nil,
        parentCommit: String? = nil,
        skipWebhooks: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.DirectoryCommitResponse {
        try await self.contract.v1.platform.hub.repos.directories.commits.create(
            owner: self.owner,
            repo: self.repo,
            LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Request.Create(files: files, parentCommit: parentCommit, skipWebhooks: skipWebhooks)
        ).body
    }

    public func createReply(
        files: [String: LangSmith.DirectoryDirectoryEntryInput]? = nil,
        parentCommit: String? = nil,
        skipWebhooks: Bool? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Reply.CreateHeaders, LangSmith.DirectoryCommitResponse> {
        try await self.contract.v1.platform.hub.repos.directories.commits.create(
            owner: self.owner,
            repo: self.repo,
            LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Request.Create(files: files, parentCommit: parentCommit, skipWebhooks: skipWebhooks)
        )
    }
}

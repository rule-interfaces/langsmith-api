public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Hub.Repo {
    public struct FilePath: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
        package let commit: String
        package let filePath: String
    }
}

extension LangSmith.Path.V1.Platform.Hub.Repo {
    public func filePath(_ commit: String, _ filePath: String) -> LangSmith.Path.V1.Platform.Hub.Repo.FilePath {
        .init(contract: contract, owner: owner, repo: repo, commit: commit, filePath: filePath)
    }
}

extension LangSmith.Path.V1.Platform.Hub.Repo.FilePath {
    public func get() async throws(LangSmith.Failure) -> [Byte] {
        try await self.contract.v1.platform.hub.repos.files.get(owner: self.owner, repo: self.repo, commit: self.commit, filePath: self.filePath).body
    }

    public func replace(_ request: [Byte]) async throws(LangSmith.Failure) -> LangSmith.DirectoryCommitResponse {
        try await self.contract.v1.platform.hub.repos.files.replace(owner: self.owner, repo: self.repo, commit: self.commit, filePath: self.filePath, request).body
    }

    public func getReply() async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply.GetHeaders, [Byte]> {
        try await self.contract.v1.platform.hub.repos.files.get(owner: self.owner, repo: self.repo, commit: self.commit, filePath: self.filePath)
    }

    public func replaceReply(
        _ request: [Byte]
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply.ReplaceHeaders, LangSmith.DirectoryCommitResponse> {
        try await self.contract.v1.platform.hub.repos.files.replace(owner: self.owner, repo: self.repo, commit: self.commit, filePath: self.filePath, request)
    }
}

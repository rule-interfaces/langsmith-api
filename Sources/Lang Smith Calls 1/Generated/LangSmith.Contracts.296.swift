public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.Repos {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
    }
}

extension LangSmith.Path.V1.Repos {
    public func callAsFunction(_ owner: String, _ repo: String) -> LangSmith.Path.V1.Repos.Item { .init(contract: contract, owner: owner, repo: repo) }
}

extension LangSmith.Path.V1.Repos.Item {
    public func get() async throws(LangSmith.Failure) -> LangSmith.GetRepoResponse { try await self.contract.v1.repos.get(owner: self.owner, repo: self.repo) }

    public func update(
        description: String? = nil,
        readme: String? = nil,
        tags: [String]? = nil,
        isPublic: Bool? = nil,
        isArchived: Bool? = nil,
        restrictedMode: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.GetRepoResponse {
        try await self.contract.v1.repos.update(
            owner: self.owner,
            repo: self.repo,
            LangSmithContracts3.V1.Repos.Request.Update(description: description, readme: readme, tags: tags, isPublic: isPublic, isArchived: isArchived, restrictedMode: restrictedMode)
        )
    }

    public func delete() async throws(LangSmith.Failure) -> JSON? { try await self.contract.v1.repos.delete(owner: self.owner, repo: self.repo).body }

    public func fork(
        repoHandle: String,
        tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        readme: String? = nil,
        description: String? = nil,
        tags: [String]? = nil,
        isPublic: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.GetRepoResponse {
        try await self.contract.v1.repos.fork(
            owner: self.owner,
            repo: self.repo,
            LangSmithContracts3.V1.Repos.Request.Fork(repoHandle: repoHandle, tagValueIds: tagValueIds, readme: readme, description: description, tags: tags, isPublic: isPublic)
        )
    }

    public func deleteReply() async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, JSON?> { try await self.contract.v1.repos.delete(owner: self.owner, repo: self.repo) }
}

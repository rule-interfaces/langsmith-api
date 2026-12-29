public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Repos.Item {
    public struct Tag: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
        package let tagName: String
    }
}

extension LangSmith.Path.V1.Repos.Item {
    public func tag(_ tagName: String) -> LangSmith.Path.V1.Repos.Item.Tag { .init(contract: contract, owner: owner, repo: repo, tagName: tagName) }
}

extension LangSmith.Path.V1.Repos.Item.Tag {
    public func get() async throws(LangSmith.Failure) -> LangSmith.RepoTag { try await self.contract.v1.repos.tags.get(owner: self.owner, repo: self.repo, tagName: self.tagName) }

    public func update(
        commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        skipWebhooks: LangSmithContracts3.V1.Repos.Tags.Request.Update.SkipWebhooks? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.RepoTag {
        try await self.contract.v1.repos.tags.update(
            owner: self.owner,
            repo: self.repo,
            tagName: self.tagName,
            LangSmithContracts3.V1.Repos.Tags.Request.Update(commitId: commitId, skipWebhooks: skipWebhooks)
        )
    }

    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.repos.tags.delete(owner: self.owner, repo: self.repo, tagName: self.tagName) }
}

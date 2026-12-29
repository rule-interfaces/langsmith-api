public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Repos.Item {
    public struct Tags: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
    }
}

extension LangSmith.Path.V1.Repos.Item {
    public var tags: LangSmith.Path.V1.Repos.Item.Tags { .init(contract: contract, owner: owner, repo: repo) }
}

extension LangSmith.Path.V1.Repos.Item.Tags {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.RepoTag] { try await self.contract.v1.repos.tags.list(owner: self.owner, repo: self.repo) }

    public func create(
        tagName: String,
        commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        skipWebhooks: LangSmithContracts3.V1.Repos.Tags.Request.Create.SkipWebhooks? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.RepoTag {
        try await self.contract.v1.repos.tags.create(
            owner: self.owner,
            repo: self.repo,
            LangSmithContracts3.V1.Repos.Tags.Request.Create(tagName: tagName, commitId: commitId, skipWebhooks: skipWebhooks)
        )
    }
}

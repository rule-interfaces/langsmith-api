public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Repos.Item {
    public struct Owners: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
    }
}

extension LangSmith.Path.V1.Repos.Item {
    public var owners: LangSmith.Path.V1.Repos.Item.Owners { .init(contract: contract, owner: owner, repo: repo) }
}

extension LangSmith.Path.V1.Repos.Item.Owners {
    public func get() async throws(LangSmith.Failure) -> LangSmith.ListRepoOwnersResponse { try await self.contract.v1.repos.owners.get(owner: self.owner, repo: self.repo) }

    public func create(email: String) async throws(LangSmith.Failure) -> LangSmith.RepoOwner {
        try await self.contract.v1.repos.owners.create(owner: self.owner, repo: self.repo, LangSmithContracts3.V1.Repos.Owners.Request.Create(email: email))
    }

    public func delete(identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.repos.owners.delete(owner: self.owner, repo: self.repo, LangSmithContracts3.V1.Repos.Owners.Request.Delete(identityId: identityId))
    }
}

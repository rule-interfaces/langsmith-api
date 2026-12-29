public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Commits {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
    }
}

extension LangSmith.Path.V1.Commits {
    public func callAsFunction(_ owner: String, _ repo: String) -> LangSmith.Path.V1.Commits.Item { .init(contract: contract, owner: owner, repo: repo) }
}

extension LangSmith.Path.V1.Commits.Item {
    public func list(
        cursor: String? = nil,
        includeStats: Bool? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        pageSize: Int64? = nil,
        tag: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.CommitsListCommitsResponse {
        try await self.contract.v1.commits.list(
            owner: self.owner,
            repo: self.repo,
            LangSmithContracts3.V1.Commits.Request.ListQuery(cursor: cursor, includeStats: includeStats, limit: limit, offset: offset, pageSize: pageSize, tag: tag)
        )
    }

    public func create(manifest: JSON, description: String? = nil, parentCommit: String? = nil, skipWebhooks: JSON? = nil) async throws(LangSmith.Failure) -> LangSmith.CommitsCreateCommitResponse {
        try await self.contract.v1.commits.create(
            owner: self.owner,
            repo: self.repo,
            LangSmithContracts3.V1.Commits.Request.Create(manifest: manifest, description: description, parentCommit: parentCommit, skipWebhooks: skipWebhooks)
        )
    }
}

public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct Commit: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
        package let commit: String
    }
}

extension LangSmith.Path.V1 {
    public func commit(_ owner: String, _ repo: String, _ commit: String) -> LangSmith.Path.V1.Commit { .init(contract: contract, owner: owner, repo: repo, commit: commit) }
}

extension LangSmith.Path.V1.Commit {
    public func get(getExamples: Bool? = nil, include: String? = nil, includeModel: Bool? = nil, isView: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.CommitsCommitResponse {
        try await self.contract.v1.commits.get(
            owner: self.owner,
            repo: self.repo,
            commit: self.commit,
            LangSmithContracts3.V1.Commits.Request.GetQuery(getExamples: getExamples, include: include, includeModel: includeModel, isView: isView)
        )
    }
}

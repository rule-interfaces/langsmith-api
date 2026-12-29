public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform {
    public struct Issue: Sendable {
        package let contract: LangSmithContracts.API
        package let id: String
    }
}

extension LangSmith.Path.V1.Platform {
    public func issue(_ id: String) -> LangSmith.Path.V1.Platform.Issue { .init(contract: contract, id: id) }
}

extension LangSmith.Path.V1.Platform.Issue {
    public func get(includeLinearContext: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.IssuesIssue {
        try await self.contract.v1.platform.issues.get(id: self.id, LangSmithContracts4.V1.Platform.Issues.Request.GetQuery(includeLinearContext: includeLinearContext))
    }

    public func views() async throws(LangSmith.Failure) { try await self.contract.v1.platform.issues.views(id: self.id) }
}

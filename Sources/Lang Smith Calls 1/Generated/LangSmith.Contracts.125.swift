import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Workspaces.Current.Members {
    public struct Batch: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current.Members {
    public var batch: LangSmith.Path.V1.Workspaces.Current.Members.Batch { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.Members.Batch {
    public func create(_ request: [LangSmith.PendingIdentityCreate]) async throws(LangSmith.Failure) -> [LangSmith.WorkspaceInviteResult] {
        try await self.contract.v1.workspaces.current.members.batch.create(request)
    }
}

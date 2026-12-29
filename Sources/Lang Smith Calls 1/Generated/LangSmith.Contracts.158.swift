import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs.Current.Members {
    public struct Batch: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current.Members {
    public var batch: LangSmith.Path.V1.Orgs.Current.Members.Batch { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Members.Batch {
    public func create(_ request: [LangSmith.PendingIdentityCreate]) async throws(LangSmith.Failure) -> [LangSmith.PendingIdentity] {
        try await self.contract.v1.orgs.current.members.batch.create(request)
    }
}

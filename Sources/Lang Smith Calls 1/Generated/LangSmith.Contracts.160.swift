import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Orgs.Current.Members.Basic {
    public struct Batch: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current.Members.Basic {
    public var batch: LangSmith.Path.V1.Orgs.Current.Members.Basic.Batch { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Members.Basic.Batch {
    public func create(_ request: [LangSmith.BasicAuthMemberCreate]) async throws(LangSmith.Failure) -> [LangSmith.UserWithPassword] {
        try await self.contract.v1.orgs.current.members.basic.batch.create(request)
    }
}

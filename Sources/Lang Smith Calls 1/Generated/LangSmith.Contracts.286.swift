import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.Me {
    public struct LsUserId: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Me {
    public var lsUserId: LangSmith.Path.V1.Me.LsUserId { .init(contract: contract) }
}

extension LangSmith.Path.V1.Me.LsUserId {
    public func get() async throws(LangSmith.Failure) -> String { try await self.contract.v1.me.lsUserId.get() }
}

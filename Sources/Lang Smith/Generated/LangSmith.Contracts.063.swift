public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Fleet.Users {
    public struct Current: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Fleet.Users {
    public var current: LangSmith.Path.V1.Fleet.Users.Current { .init(contract: contract) }
}

extension LangSmith.Path.V1.Fleet.Users.Current {
    public func get() async throws(LangSmith.Failure) -> LangSmith.UsersUser { try await self.contract.v1.fleet.users.current.get() }
}

public import LangSmith_Calls_1
import LangSmith_Contracts_4
public import LangSmith_Types
public import LangSmith_Types_2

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

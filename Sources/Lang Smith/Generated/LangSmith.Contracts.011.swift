public import JSON
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Platform.Sessions.Item {
    public struct User: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: String
        package let userId: String
    }
}

extension LangSmith.Path.V1.Platform.Sessions.Item {
    public func user(_ userId: String) -> LangSmith.Path.V1.Platform.Sessions.Item.User { .init(contract: contract, sessionId: sessionId, userId: userId) }
}

extension LangSmith.Path.V1.Platform.Sessions.Item.User {
    public func get() async throws(LangSmith.Failure) -> LangSmith.EndusersUser { try await self.contract.v1.platform.sessions.users.get(sessionId: self.sessionId, userId: self.userId) }

    public func update(traits: JSON) async throws(LangSmith.Failure) -> LangSmith.EndusersUser {
        try await self.contract.v1.platform.sessions.users.update(sessionId: self.sessionId, userId: self.userId, LangSmithContracts4.V1.Platform.Sessions.Users.Request.Update(traits: traits))
    }
}

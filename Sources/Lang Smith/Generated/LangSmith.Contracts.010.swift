public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Sessions.Item {
    public struct Users: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: String
    }
}

extension LangSmith.Path.V1.Platform.Sessions.Item {
    public var users: LangSmith.Path.V1.Platform.Sessions.Item.Users { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V1.Platform.Sessions.Item.Users {
    public func list(pageSize: Int64? = nil, cursor: String? = nil, userIdPrefix: String? = nil) async throws(LangSmith.Failure) -> LangSmith.EndusersListResponse {
        try await self.contract.v1.platform.sessions.users.list(
            sessionId: self.sessionId,
            LangSmithContracts4.V1.Platform.Sessions.Users.Request.ListQuery(pageSize: pageSize, cursor: cursor, userIdPrefix: userIdPrefix)
        )
    }

    public func create(userId: String, traits: JSON? = nil) async throws(LangSmith.Failure) -> LangSmith.EndusersUser {
        try await self.contract.v1.platform.sessions.users.create(sessionId: self.sessionId, LangSmithContracts4.V1.Platform.Sessions.Users.Request.Create(userId: userId, traits: traits)).body
    }

    public func createReply(
        userId: String,
        traits: JSON? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Sessions.Users.Reply.CreateHeaders, LangSmith.EndusersUser> {
        try await self.contract.v1.platform.sessions.users.create(sessionId: self.sessionId, LangSmithContracts4.V1.Platform.Sessions.Users.Request.Create(userId: userId, traits: traits))
    }
}

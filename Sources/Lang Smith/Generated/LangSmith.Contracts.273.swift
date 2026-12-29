public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path {
    public struct Userinfo: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path {
    public var userinfo: LangSmith.Path.Userinfo { .init(contract: contract) }
}

extension LangSmith.Path.Userinfo {
    public func get() async throws(LangSmith.Failure) -> LangSmith.OauthUserinfoResponse { try await self.contract.userinfo.get() }
}

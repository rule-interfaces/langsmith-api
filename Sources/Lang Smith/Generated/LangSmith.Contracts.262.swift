public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.Oauth.Device {
    public struct Authorize: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Oauth.Device {
    public var authorize: LangSmith.Path.Oauth.Device.Authorize { .init(contract: contract) }
}

extension LangSmith.Path.Oauth.Device.Authorize {
    public func create(organizationId: String, userCode: String, workspaceId: String? = nil) async throws(LangSmith.Failure) -> [String: String] {
        try await self.contract.oauth.device.authorize.create(
            LangSmithContracts.API.Oauth.Device.Authorize.Request.Create(organizationId: organizationId, userCode: userCode, workspaceId: workspaceId)
        )
    }
}

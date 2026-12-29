public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.Oauth.Device {
    public struct Code: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Oauth.Device {
    public var code: LangSmith.Path.Oauth.Device.Code { .init(contract: contract) }
}

extension LangSmith.Path.Oauth.Device.Code {
    public func create(clientId: String) async throws(LangSmith.Failure) -> LangSmith.OauthDeviceCodeResponse {
        try await self.contract.oauth.device.code.create(LangSmithContracts.API.Oauth.Device.Code.Request.Create(clientId: clientId))
    }
}

public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthClientPublicMetadata: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientName: String?
        public var clientUri: String?
        public var logoUri: String?
        public var policyUri: String?
        public var snowflake: LangSmith.OauthDeviceTarget?
        public var snowflakeRequest: String?
        public var tosUri: String?

        public init(
            clientId: String? = nil,
            clientName: String? = nil,
            clientUri: String? = nil,
            logoUri: String? = nil,
            policyUri: String? = nil,
            snowflake: LangSmith.OauthDeviceTarget? = nil,
            snowflakeRequest: String? = nil,
            tosUri: String? = nil
        ) {
            self.clientId = clientId
            self.clientName = clientName
            self.clientUri = clientUri
            self.logoUri = logoUri
            self.policyUri = policyUri
            self.snowflake = snowflake
            self.snowflakeRequest = snowflakeRequest
            self.tosUri = tosUri
        }
    }
}

public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressesResolveResponse: Hashable, Sendable, JSON.Coded {
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.sessionId = sessionId
        }
    }
}

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalSecretsResponse: Hashable, Sendable, JSON.Coded {
        public var encryptedSecrets: String
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(encryptedSecrets: String, tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.encryptedSecrets = encryptedSecrets
            self.tenantId = tenantId
        }
    }
}

public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FederationRule: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var oidcIntegrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var issuer: String
        public var displayName: String
        public var subject: String
        public var claims: [String: String]
        public var isEnabled: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            oidcIntegrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            issuer: String,
            displayName: String,
            subject: String,
            claims: [String: String],
            isEnabled: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.serviceAccountId = serviceAccountId
            self.oidcIntegrationId = oidcIntegrationId
            self.issuer = issuer
            self.displayName = displayName
            self.subject = subject
            self.claims = claims
            self.isEnabled = isEnabled
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

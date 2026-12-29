public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogWorkloadTokenExchange: Hashable, Sendable, JSON.Coded {
        public var federationRuleId: String
        public var serviceAccountId: String
        public var issuer: String
        public var subject: String?
        public var refusalReason: String?
        public var jti: String?
        public var exp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            federationRuleId: String,
            serviceAccountId: String,
            issuer: String,
            subject: String? = nil,
            refusalReason: String? = nil,
            jti: String? = nil,
            exp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.federationRuleId = federationRuleId
            self.serviceAccountId = serviceAccountId
            self.issuer = issuer
            self.subject = subject
            self.refusalReason = refusalReason
            self.jti = jti
            self.exp = exp
        }
    }
}

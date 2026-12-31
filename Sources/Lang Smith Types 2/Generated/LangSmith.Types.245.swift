public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogAgentAccessToken: Hashable, Sendable, JSON.Coded {
        public var sub: String
        public var lsAgentId: String
        public var lsAgentUuid: String
        public var lsEnv: String
        public var lsProof: String
        public var aud: String
        public var jti: String
        public var exp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lsDeploymentId: String
        public var lsUserId: String?
        public var lsTrigger: LangSmith.AuditLogAgentAccessTokenTrigger?

        public init(
            sub: String,
            lsAgentId: String,
            lsAgentUuid: String,
            lsEnv: String,
            lsProof: String,
            aud: String,
            jti: String,
            exp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lsDeploymentId: String,
            lsUserId: String? = nil,
            lsTrigger: LangSmith.AuditLogAgentAccessTokenTrigger? = nil
        ) {
            self.sub = sub
            self.lsAgentId = lsAgentId
            self.lsAgentUuid = lsAgentUuid
            self.lsEnv = lsEnv
            self.lsProof = lsProof
            self.aud = aud
            self.jti = jti
            self.exp = exp
            self.lsDeploymentId = lsDeploymentId
            self.lsUserId = lsUserId
            self.lsTrigger = lsTrigger
        }
    }
}

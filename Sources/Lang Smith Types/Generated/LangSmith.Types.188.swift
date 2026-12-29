public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake)
    public struct AuditLogMessage: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var operationName: String
        public var requestTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var operationSucceeded: Bool?
        public var apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var enrichments: LangSmith.AuditLogEnrichments?

        @inline(never)
        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            operationName: String,
            requestTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            operationSucceeded: Bool? = nil,
            apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            enrichments: LangSmith.AuditLogEnrichments? = nil
        ) {
            self.id = id
            self.operationName = operationName
            self.requestTime = requestTime
            self.operationSucceeded = operationSucceeded
            self.apiKeyId = apiKeyId
            self.userId = userId
            self.lsUserId = lsUserId
            self.organizationId = organizationId
            self.workspaceId = workspaceId
            self.enrichments = enrichments
        }
    }
}

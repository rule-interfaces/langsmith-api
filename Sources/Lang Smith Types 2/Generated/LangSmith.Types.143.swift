public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantShareRunToken: Hashable, Sendable, JSON.Coded {
        public let type: LangSmith.TenantShareRunToken.TypeValue
        public var shareToken: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var runName: String?
        public var runType: String?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sessionName: String?

        public init(
            shareToken: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            runName: String? = nil,
            runType: String? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sessionName: String? = nil
        ) {
            self.shareToken = shareToken
            self.createdAt = createdAt
            self.runId = runId
            self.runName = runName
            self.runType = runType
            self.sessionId = sessionId
            self.sessionName = sessionName
            self.type = .run
        }

        private init(
            type: LangSmith.TenantShareRunToken.TypeValue,
            shareToken: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            runName: String?,
            runType: String?,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            sessionName: String?
        ) {
            self.type = type
            self.shareToken = shareToken
            self.createdAt = createdAt
            self.runId = runId
            self.runName = runName
            self.runType = runType
            self.sessionId = sessionId
            self.sessionName = sessionName
        }
    }
}

extension LangSmith.TenantShareRunToken.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.TenantShareRunToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case run
    }
}

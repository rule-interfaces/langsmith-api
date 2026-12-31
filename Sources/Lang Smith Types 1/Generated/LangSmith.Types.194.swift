public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GranularUsageDimensions: Hashable, Sendable, JSON.Coded {
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var userEmail: String?
        public var apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var apiKeyShortKey: String?
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var projectName: String?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var workspaceName: String?
        public var traceTier: LangSmith.GranularUsageDimensions.TraceTier?

        public init(
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            userEmail: String? = nil,
            apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            apiKeyShortKey: String? = nil,
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            projectName: String? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            workspaceName: String? = nil,
            traceTier: LangSmith.GranularUsageDimensions.TraceTier? = nil
        ) {
            self.userId = userId
            self.userEmail = userEmail
            self.apiKeyId = apiKeyId
            self.apiKeyShortKey = apiKeyShortKey
            self.projectId = projectId
            self.projectName = projectName
            self.workspaceId = workspaceId
            self.workspaceName = workspaceName
            self.traceTier = traceTier
        }
    }
}

extension LangSmith.GranularUsageDimensions.TraceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "longlived": .longlived
            case "shortlived": .shortlived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .longlived: "longlived"
        case .shortlived: "shortlived"
        case .other(let value): value
        }
    }
}

extension LangSmith.GranularUsageDimensions {
    public enum TraceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longlived
        case shortlived
        case other(String)
    }
}

public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomappsCustomApp: Hashable, Sendable, JSON.Coded {
        public var contextType: LangSmith.CustomappsCustomApp.ContextType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var currentVersion: Int64
        public var entrypoint: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isDeployed: Bool
        public var name: String
        public var scope: LangSmith.CustomappsCustomApp.Scope
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("views_7d")
        public var views7D: Int64
        public var createdBy: String?
        public var files: [String: String]?
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updatedBy: String?

        public init(
            contextType: LangSmith.CustomappsCustomApp.ContextType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            currentVersion: Int64,
            entrypoint: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isDeployed: Bool,
            name: String,
            scope: LangSmith.CustomappsCustomApp.Scope,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            views7D: Int64,
            createdBy: String? = nil,
            files: [String: String]? = nil,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedBy: String? = nil
        ) {
            self.contextType = contextType
            self.createdAt = createdAt
            self.currentVersion = currentVersion
            self.entrypoint = entrypoint
            self.id = id
            self.isDeployed = isDeployed
            self.name = name
            self.scope = scope
            self.updatedAt = updatedAt
            self.views7D = views7D
            self.createdBy = createdBy
            self.files = files
            self.tenantId = tenantId
            self.updatedBy = updatedBy
        }
    }
}

extension LangSmith.CustomappsCustomApp.ContextType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "annotation_queue": .annotationQueue
            case "thread": .thread
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .annotationQueue: "annotation_queue"
        case .thread: "thread"
        case .other(let value): value
        }
    }
}

extension LangSmith.CustomappsCustomApp.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace": .workspace
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspace: "workspace"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension LangSmith.CustomappsCustomApp {
    public enum ContextType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case annotationQueue
        case thread
        case other(String)
    }
}

extension LangSmith.CustomappsCustomApp {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspace
        case organization
        case other(String)
    }
}

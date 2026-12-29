public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesBrowserAttachment: Hashable, Sendable, JSON.Coded {
        public var actUrl: String?
        public var apiCdpUrl: String?
        public var cdpUrl: String?
        public var clients: [String]?
        public var controller: LangSmith.SandboxesBrowserAttachment.Controller?
        public var createdAt: String?
        public var height: Int64?
        public var id: String?
        public var linksExpireAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var localhostAlias: String?
        public var name: String?
        public var reason: String?
        public var sandbox: String?
        public var tabs: [LangSmith.SandboxesBrowserTab]?
        public var unrestricted: Bool?
        public var viewUrl: String?
        public var width: Int64?

        public init(
            actUrl: String? = nil,
            apiCdpUrl: String? = nil,
            cdpUrl: String? = nil,
            clients: [String]? = nil,
            controller: LangSmith.SandboxesBrowserAttachment.Controller? = nil,
            createdAt: String? = nil,
            height: Int64? = nil,
            id: String? = nil,
            linksExpireAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            localhostAlias: String? = nil,
            name: String? = nil,
            reason: String? = nil,
            sandbox: String? = nil,
            tabs: [LangSmith.SandboxesBrowserTab]? = nil,
            unrestricted: Bool? = nil,
            viewUrl: String? = nil,
            width: Int64? = nil
        ) {
            self.actUrl = actUrl
            self.apiCdpUrl = apiCdpUrl
            self.cdpUrl = cdpUrl
            self.clients = clients
            self.controller = controller
            self.createdAt = createdAt
            self.height = height
            self.id = id
            self.linksExpireAt = linksExpireAt
            self.localhostAlias = localhostAlias
            self.name = name
            self.reason = reason
            self.sandbox = sandbox
            self.tabs = tabs
            self.unrestricted = unrestricted
            self.viewUrl = viewUrl
            self.width = width
        }
    }
}

extension LangSmith.SandboxesBrowserAttachment.Controller {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agent": .agent
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agent: "agent"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxesBrowserAttachment {
    public enum Controller: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agent
        case user
        case other(String)
    }
}

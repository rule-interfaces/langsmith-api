public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesServiceURLResponse: Hashable, Sendable, JSON.Coded {
        public var access: LangSmith.SandboxesServiceURLResponse.Access?
        public var browserUrl: String?
        public var embedOrigins: [String]?
        public var embedUrl: String?
        public var expiresAt: String?
        public var serviceUrl: String?
        public var token: String?

        public init(
            access: LangSmith.SandboxesServiceURLResponse.Access? = nil,
            browserUrl: String? = nil,
            embedOrigins: [String]? = nil,
            embedUrl: String? = nil,
            expiresAt: String? = nil,
            serviceUrl: String? = nil,
            token: String? = nil
        ) {
            self.access = access
            self.browserUrl = browserUrl
            self.embedOrigins = embedOrigins
            self.embedUrl = embedUrl
            self.expiresAt = expiresAt
            self.serviceUrl = serviceUrl
            self.token = token
        }
    }
}

extension LangSmith.SandboxesServiceURLResponse.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "restricted": .restricted
            case "workspace": .workspace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .restricted: "restricted"
        case .workspace: "workspace"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxesServiceURLResponse {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case restricted
        case workspace
        case other(String)
    }
}

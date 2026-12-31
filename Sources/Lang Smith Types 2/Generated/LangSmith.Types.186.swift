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
    public struct SandboxesServiceURLGrantResponse: Hashable, Sendable, JSON.Coded {
        public var access: LangSmith.SandboxesServiceURLGrantResponse.Access
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var port: Int64
        public var createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var embedOrigins: [String]?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            access: LangSmith.SandboxesServiceURLGrantResponse.Access,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            port: Int64,
            createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            embedOrigins: [String]? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.access = access
            self.createdAt = createdAt
            self.port = port
            self.createdBy = createdBy
            self.embedOrigins = embedOrigins
            self.expiresAt = expiresAt
        }
    }
}

extension LangSmith.SandboxesServiceURLGrantResponse.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "token": .token
            case "restricted": .restricted
            case "workspace": .workspace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .token: "token"
        case .restricted: "restricted"
        case .workspace: "workspace"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxesServiceURLGrantResponse {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case token
        case restricted
        case workspace
        case other(String)
    }
}

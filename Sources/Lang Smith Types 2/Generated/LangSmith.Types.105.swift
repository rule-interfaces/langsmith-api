public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadsSandboxRef: Hashable, Sendable, JSON.Coded {
        public var sandboxSlug: String
        public var scope: LangSmith.ThreadsSandboxRef.Scope
        public var status: LangSmith.ThreadsSandboxRef.Status

        public init(sandboxSlug: String, scope: LangSmith.ThreadsSandboxRef.Scope, status: LangSmith.ThreadsSandboxRef.Status) {
            self.sandboxSlug = sandboxSlug
            self.scope = scope
            self.status = status
        }
    }
}

extension LangSmith.ThreadsSandboxRef.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agent": .agent
            case "thread": .thread
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agent: "agent"
        case .thread: "thread"
        case .other(let value): value
        }
    }
}

extension LangSmith.ThreadsSandboxRef.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "provisioning": .provisioning
            case "ready": .ready
            case "failed": .failed
            case "stopped": .stopped
            case "deleting": .deleting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioning: "provisioning"
        case .ready: "ready"
        case .failed: "failed"
        case .stopped: "stopped"
        case .deleting: "deleting"
        case .other(let value): value
        }
    }
}

extension LangSmith.ThreadsSandboxRef {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agent
        case thread
        case other(String)
    }
}

extension LangSmith.ThreadsSandboxRef {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case ready
        case failed
        case stopped
        case deleting
        case other(String)
    }
}

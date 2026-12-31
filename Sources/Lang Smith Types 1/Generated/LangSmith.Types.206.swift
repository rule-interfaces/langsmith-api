public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsSandboxConfig: Hashable, Sendable, JSON.Coded {
        public var deleteAfterStopSeconds: Int64?
        public var idleTtlSeconds: Int64?
        public var policyIds: [String]?
        public var sandboxId: String?
        public var sandboxSlug: String?
        public var scope: LangSmith.AgentsSandboxConfig.Scope?
        public var snapshotId: String?
        public var status: String?

        public init(
            deleteAfterStopSeconds: Int64? = nil,
            idleTtlSeconds: Int64? = nil,
            policyIds: [String]? = nil,
            sandboxId: String? = nil,
            sandboxSlug: String? = nil,
            scope: LangSmith.AgentsSandboxConfig.Scope? = nil,
            snapshotId: String? = nil,
            status: String? = nil
        ) {
            self.deleteAfterStopSeconds = deleteAfterStopSeconds
            self.idleTtlSeconds = idleTtlSeconds
            self.policyIds = policyIds
            self.sandboxId = sandboxId
            self.sandboxSlug = sandboxSlug
            self.scope = scope
            self.snapshotId = snapshotId
            self.status = status
        }
    }
}

extension LangSmith.AgentsSandboxConfig.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "thread": .thread
            case "agent": .agent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .thread: "thread"
        case .agent: "agent"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentsSandboxConfig {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thread
        case agent
        case other(String)
    }
}

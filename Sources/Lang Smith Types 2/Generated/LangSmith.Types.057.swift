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
    public struct ServiceAccount: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var defaultWorkspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lifecycle: LangSmith.ServiceAccount.Lifecycle?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            defaultWorkspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lifecycle: LangSmith.ServiceAccount.Lifecycle? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.organizationId = organizationId
            self.defaultWorkspaceId = defaultWorkspaceId
            self.lifecycle = lifecycle
        }
    }
}

extension LangSmith.ServiceAccount.Lifecycle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEY_MANAGED": .keyManaged
            case "INDEPENDENT": .independent
            case "AGENT_MANAGED": .agentManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keyManaged: "KEY_MANAGED"
        case .independent: "INDEPENDENT"
        case .agentManaged: "AGENT_MANAGED"
        case .other(let value): value
        }
    }
}

extension LangSmith.ServiceAccount {
    public enum Lifecycle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyManaged
        case independent
        case agentManaged
        case other(String)
    }
}

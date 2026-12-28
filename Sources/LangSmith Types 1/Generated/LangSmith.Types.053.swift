public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptWebhook: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var headers: JSON?
        public var includePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var excludePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var triggers: [LangSmith.PromptWebhook.Triggers]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            headers: JSON? = nil,
            includePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            excludePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            triggers: [LangSmith.PromptWebhook.Triggers]? = nil
        ) {
            self.url = url
            self.id = id
            self.tenantId = tenantId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.headers = headers
            self.includePrompts = includePrompts
            self.excludePrompts = excludePrompts
            self.triggers = triggers
        }
    }
}

extension LangSmith.PromptWebhook.Triggers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "commit": .commit
            case "tag:create": .tagCreate
            case "tag:update": .tagUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commit: "commit"
        case .tagCreate: "tag:create"
        case .tagUpdate: "tag:update"
        case .other(let value): value
        }
    }
}

extension LangSmith.PromptWebhook {
    public enum Triggers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commit
        case tagCreate
        case tagUpdate
        case other(String)
    }
}

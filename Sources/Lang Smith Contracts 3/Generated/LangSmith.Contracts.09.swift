public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PromptWebhooks: PromptWebhooks.Interface, Sendable {
        public protocol Interface {
            var test: LangSmithContracts3.V1.PromptWebhooks.Test { get }
            func list() async throws(LangSmith.Failure) -> [LangSmith.PromptWebhook]
            func create(
                _ request: LangSmithContracts3.V1.PromptWebhooks.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts3.V1.PromptWebhooks.Reply.CreateHeaders, LangSmith.PromptWebhook>
            func get(webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.PromptWebhook
            func update(webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts3.V1.PromptWebhooks.Request.Update) async throws(LangSmith.Failure) -> LangSmith.PromptWebhook
            func delete(webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts3.V1.PromptWebhooks: HTTP.Interface {}

extension LangSmithContracts3.V1.PromptWebhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/prompt-webhooks"
    }
}

extension LangSmithContracts3.V1.PromptWebhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/prompt-webhooks"
        HTTP.Body.json(LangSmithContracts3.V1.PromptWebhooks.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts3.V1.PromptWebhooks.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.PromptWebhook.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts3.V1.PromptWebhooks.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.PromptWebhook.coder)), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts3.V1.PromptWebhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/prompt-webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.PromptWebhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/prompt-webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts3.V1.PromptWebhooks.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.PromptWebhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/prompt-webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.PromptWebhooks {
    public enum Request {}
}

extension LangSmithContracts3.V1.PromptWebhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var headers: JSON?
        public var includePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var excludePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var triggers: [LangSmithContracts3.V1.PromptWebhooks.Request.Create.Triggers]?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            headers: JSON? = nil,
            includePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            excludePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            triggers: [LangSmithContracts3.V1.PromptWebhooks.Request.Create.Triggers]? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.url = url
            self.headers = headers
            self.includePrompts = includePrompts
            self.excludePrompts = excludePrompts
            self.triggers = triggers
            self.id = id
        }
    }
}

extension LangSmithContracts3.V1.PromptWebhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var includePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var excludePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var headers: JSON?
        public var triggers: [LangSmithContracts3.V1.PromptWebhooks.Request.Update.Triggers]?

        public init(
            includePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            excludePrompts: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            headers: JSON? = nil,
            triggers: [LangSmithContracts3.V1.PromptWebhooks.Request.Update.Triggers]? = nil
        ) {
            self.includePrompts = includePrompts
            self.excludePrompts = excludePrompts
            self.url = url
            self.headers = headers
            self.triggers = triggers
        }
    }
}

extension LangSmithContracts3.V1.PromptWebhooks {
    public enum Reply {}
}

extension LangSmithContracts3.V1.PromptWebhooks.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts3.V1.PromptWebhooks.Request.Create.Triggers {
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

extension LangSmithContracts3.V1.PromptWebhooks.Request.Create {
    public enum Triggers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commit
        case tagCreate
        case tagUpdate
        case other(String)
    }
}

extension LangSmithContracts3.V1.PromptWebhooks.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts3.V1.PromptWebhooks.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts3.V1.PromptWebhooks.Request.Update.Triggers {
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

extension LangSmithContracts3.V1.PromptWebhooks.Request.Update {
    public enum Triggers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commit
        case tagCreate
        case tagUpdate
        case other(String)
    }
}

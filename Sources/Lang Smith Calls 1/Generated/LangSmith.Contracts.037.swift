public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sandboxes.Browsers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attachments: Attachments.Interface, Sendable {
        public protocol Interface {
            var tabs: LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs { get }
            func create(name: String, _ request: LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Create) async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserAttachment
            func update(
                name: String,
                attachmentId: String,
                _ request: LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserAttachment
            func delete(name: String, attachmentId: String) async throws(LangSmith.Failure)
            func controller(
                name: String,
                attachmentId: String,
                _ request: LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Controller
            ) async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserAttachment
            func links(
                name: String,
                attachmentId: String,
                _ request: LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Links
            ) async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserWindowLinks
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/browsers"
        \.name
        "attachments"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Create.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/sandboxes/browsers"
        \.name
        "attachments"
        \.attachmentId
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Update.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/sandboxes/browsers"
        \.name
        "attachments"
        \.attachmentId
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Controller: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/browsers"
        \.name
        "attachments"
        \.attachmentId
        "controller"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Controller.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Links: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/browsers"
        \.name
        "attachments"
        \.attachmentId
        "links"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Links.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var controller: LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Create.Controller?
        public var height: Int64?
        public var name: String?
        public var sandbox: String?
        public var shareLocalhost: Bool?
        public var unrestricted: Bool?
        public var width: Int64?

        public init(
            controller: LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Create.Controller? = nil,
            height: Int64? = nil,
            name: String? = nil,
            sandbox: String? = nil,
            shareLocalhost: Bool? = nil,
            unrestricted: Bool? = nil,
            width: Int64? = nil
        ) {
            self.controller = controller
            self.height = height
            self.name = name
            self.sandbox = sandbox
            self.shareLocalhost = shareLocalhost
            self.unrestricted = unrestricted
            self.width = width
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var height: Int64?
        public var width: Int64?

        public init(height: Int64? = nil, width: Int64? = nil) {
            self.height = height
            self.width = width
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Controller: Hashable, Sendable, JSON.Coded {
        public var controller: LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Controller.ControllerValue?

        public init(controller: LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Controller.ControllerValue? = nil) {
            self.controller = controller
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var embedOrigins: [String]?
        public var ttlSeconds: Int64?

        public init(embedOrigins: [String]? = nil, ttlSeconds: Int64? = nil) {
            self.embedOrigins = embedOrigins
            self.ttlSeconds = ttlSeconds
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Create.Controller {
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

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Create {
    public enum Controller: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agent
        case user
        case other(String)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Controller.ControllerValue {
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

extension LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Request.Controller {
    public enum ControllerValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agent
        case user
        case other(String)
    }
}

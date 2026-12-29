public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomApps: CustomApps.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts.API.V2.CustomApps.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.CustomappsListCustomAppsResponse
            func create(
                _ request: LangSmithContracts.API.V2.CustomApps.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.CustomApps.Reply.CreateHeaders, LangSmith.CustomappsCustomApp>
            func get(
                customAppId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts.API.V2.CustomApps.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.CustomappsCustomApp
            func update(
                customAppId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts.API.V2.CustomApps.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.CustomappsCustomApp
            func delete(customAppId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts.API.V2.CustomApps: HTTP.Interface {}

extension LangSmithContracts.API.V2.CustomApps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/custom-apps"
        HTTP.Query.form(LangSmithContracts.API.V2.CustomApps.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.CustomApps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/custom-apps"
        HTTP.Body.json(LangSmithContracts.API.V2.CustomApps.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts.API.V2.CustomApps.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.CustomappsCustomApp.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts.API.V2.CustomApps.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.CustomappsCustomApp.coder)), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts.API.V2.CustomApps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/custom-apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts.API.V2.CustomApps.Request.GetQuery.self)
    }
}

extension LangSmithContracts.API.V2.CustomApps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/custom-apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts.API.V2.CustomApps.Request.Update.self)
    }
}

extension LangSmithContracts.API.V2.CustomApps.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/custom-apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts.API.V2.CustomApps {
    public enum Request {}
}

extension LangSmithContracts.API.V2.CustomApps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?
        public var contextType: LangSmithContracts.API.V2.CustomApps.Request.ListQuery.ContextType?
        public var tagValueId: [String]?
        public var includeUndeployed: Bool?

        public init(
            pageSize: Int64? = nil,
            cursor: String? = nil,
            contextType: LangSmithContracts.API.V2.CustomApps.Request.ListQuery.ContextType? = nil,
            tagValueId: [String]? = nil,
            includeUndeployed: Bool? = nil
        ) {
            self.pageSize = pageSize
            self.cursor = cursor
            self.contextType = contextType
            self.tagValueId = tagValueId
            self.includeUndeployed = includeUndeployed
        }
    }
}

extension LangSmithContracts.API.V2.CustomApps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var entrypoint: String
        public var files: [String: String]
        public var name: String
        public var contextType: LangSmithContracts.API.V2.CustomApps.Request.Create.ContextType?
        public var sourceArchive: String?

        public init(entrypoint: String, files: [String: String], name: String, contextType: LangSmithContracts.API.V2.CustomApps.Request.Create.ContextType? = nil, sourceArchive: String? = nil) {
            self.entrypoint = entrypoint
            self.files = files
            self.name = name
            self.contextType = contextType
            self.sourceArchive = sourceArchive
        }
    }
}

extension LangSmithContracts.API.V2.CustomApps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeFiles: Bool?

        public init(includeFiles: Bool? = nil) {
            self.includeFiles = includeFiles
        }
    }
}

extension LangSmithContracts.API.V2.CustomApps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var entrypoint: String?
        public var files: [String: String]?
        public var name: String?
        public var sourceArchive: String?

        public init(entrypoint: String? = nil, files: [String: String]? = nil, name: String? = nil, sourceArchive: String? = nil) {
            self.entrypoint = entrypoint
            self.files = files
            self.name = name
            self.sourceArchive = sourceArchive
        }
    }
}

extension LangSmithContracts.API.V2.CustomApps {
    public enum Reply {}
}

extension LangSmithContracts.API.V2.CustomApps.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.CustomApps.Request.ListQuery.ContextType {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.CustomApps.Request.ListQuery {
    public enum ContextType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case annotationQueue = "annotation_queue"
        case thread
    }
}

extension LangSmithContracts.API.V2.CustomApps.Request.Create.ContextType {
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

extension LangSmithContracts.API.V2.CustomApps.Request.Create {
    public enum ContextType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case annotationQueue
        case thread
        case other(String)
    }
}

extension LangSmithContracts.API.V2.CustomApps.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts.API.V2.CustomApps.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

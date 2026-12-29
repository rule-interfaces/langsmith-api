public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            var rename: LangSmithContracts1.V1.Sessions.Views.Rename { get }
            func list(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts1.V1.Sessions.Views.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.FilterView]
            func create(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts1.V1.Sessions.Views.Request.Create) async throws(LangSmith.Failure) -> LangSmith.FilterView
            func get(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, viewId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.FilterView
            func update(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                viewId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Sessions.Views.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.FilterView
            func delete(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, viewId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Views: HTTP.Interface {}

extension LangSmithContracts1.V1.Sessions.Views.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "views"
        HTTP.Query.form(LangSmithContracts1.V1.Sessions.Views.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Views.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "views"
        HTTP.Body.json(LangSmithContracts1.V1.Sessions.Views.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Views.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "views"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Views.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "views"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts1.V1.Sessions.Views.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Views.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "views"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Views {
    public enum Request {}
}

extension LangSmithContracts1.V1.Sessions.Views.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: LangSmithContracts1.V1.Sessions.Views.Request.ListQuery.TypeValue?

        public init(type: LangSmithContracts1.V1.Sessions.Views.Request.ListQuery.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Views.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var description: String?
        public var duration: String?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filterString: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var syntaxVersion: Int64?
        public var threadFilterString: String?
        public var traceFilterString: String?
        public var treeFilterString: String?
        public var type: LangSmithContracts1.V1.Sessions.Views.Request.Create.TypeValue?

        public init(
            displayName: String,
            description: String? = nil,
            duration: String? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterString: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            syntaxVersion: Int64? = nil,
            threadFilterString: String? = nil,
            traceFilterString: String? = nil,
            treeFilterString: String? = nil,
            type: LangSmithContracts1.V1.Sessions.Views.Request.Create.TypeValue? = nil
        ) {
            self.displayName = displayName
            self.description = description
            self.duration = duration
            self.endTime = endTime
            self.filterString = filterString
            self.startTime = startTime
            self.syntaxVersion = syntaxVersion
            self.threadFilterString = threadFilterString
            self.traceFilterString = traceFilterString
            self.treeFilterString = treeFilterString
            self.type = type
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Views.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var displayName: String?
        public var duration: String?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filterString: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var syntaxVersion: Int64?
        public var threadFilterString: String?
        public var traceFilterString: String?
        public var treeFilterString: String?
        public var type: LangSmithContracts1.V1.Sessions.Views.Request.Update.TypeValue?

        public init(
            description: String? = nil,
            displayName: String? = nil,
            duration: String? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterString: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            syntaxVersion: Int64? = nil,
            threadFilterString: String? = nil,
            traceFilterString: String? = nil,
            treeFilterString: String? = nil,
            type: LangSmithContracts1.V1.Sessions.Views.Request.Update.TypeValue? = nil
        ) {
            self.description = description
            self.displayName = displayName
            self.duration = duration
            self.endTime = endTime
            self.filterString = filterString
            self.startTime = startTime
            self.syntaxVersion = syntaxVersion
            self.threadFilterString = threadFilterString
            self.traceFilterString = traceFilterString
            self.treeFilterString = treeFilterString
            self.type = type
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Views.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Sessions.Views.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case runs
        case threads
        case singleRun = "single_run"
    }
}

extension LangSmithContracts1.V1.Sessions.Views.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "runs": .runs
            case "threads": .threads
            case "single_run": .singleRun
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .runs: "runs"
        case .threads: "threads"
        case .singleRun: "single_run"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Views.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runs
        case threads
        case singleRun
        case other(String)
    }
}

extension LangSmithContracts1.V1.Sessions.Views.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "runs": .runs
            case "threads": .threads
            case "single_run": .singleRun
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .runs: "runs"
        case .threads: "threads"
        case .singleRun: "single_run"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Views.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runs
        case threads
        case singleRun
        case other(String)
    }
}

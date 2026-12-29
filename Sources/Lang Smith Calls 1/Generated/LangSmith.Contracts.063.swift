public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var views: LangSmithContracts.API.V2.Sessions.Views { get }
            func list(_ query: LangSmithContracts.API.V2.Sessions.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.TracerSessionsListSessionsV2Response
            func create(
                _ query: LangSmithContracts.API.V2.Sessions.Request.CreateQuery,
                _ request: LangSmithContracts.API.V2.Sessions.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sessions.Reply.CreateHeaders, LangSmith.Session>
            func delete(_ query: LangSmithContracts.API.V2.Sessions.Request.DeleteQuery) async throws(LangSmith.Failure) -> LangSmith.TracerSessionsDeleteSessionsResponse
            func get(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts.API.V2.Sessions.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.Session
            func update(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts.API.V2.Sessions.Request.Update) async throws(LangSmith.Failure) -> LangSmith.Session
            func delete(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts.API.V2.Sessions: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sessions"
        HTTP.Query.form(LangSmithContracts.API.V2.Sessions.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sessions"
        HTTP.Query.form(LangSmithContracts.API.V2.Sessions.Request.CreateQuery.self)
        HTTP.Body.json(LangSmithContracts.API.V2.Sessions.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts.API.V2.Sessions.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.Session.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts.API.V2.Sessions.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.Session.coder)), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts.API.V2.Sessions.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/sessions"
        HTTP.Query.form(LangSmithContracts.API.V2.Sessions.Request.DeleteQuery.self).minimum(1, "session_ids") { $0.sessionIds.count }
    }
}

extension LangSmithContracts.API.V2.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts.API.V2.Sessions.Request.GetQuery.self)
    }
}

extension LangSmithContracts.API.V2.Sessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts.API.V2.Sessions.Request.Update.self)
    }
}

extension LangSmithContracts.API.V2.Sessions.DeleteSessionId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts.API.V2.Sessions {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        public var name: String?
        public var nameContains: String?
        public var referenceDatasetId: [String]?
        public var type: [LangSmithContracts.API.V2.Sessions.Request.ListQuery.TypeValue]?
        public var tagValueId: [String]?
        public var metadata: String?
        public var filter: String?
        public var sortBy: LangSmithContracts.API.V2.Sessions.Request.ListQuery.SortBy?
        public var sortOrder: LangSmithContracts.API.V2.Sessions.Request.ListQuery.SortOrder?
        public var sortByFeedbackKey: String?
        public var sortByFeedbackSource: LangSmithContracts.API.V2.Sessions.Request.ListQuery.SortByFeedbackSource?
        public var datasetVersion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var includeStats: Bool?
        public var includeFacets: Bool?
        public var useApproxStats: Bool?
        public var statsStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var statsSelect: [String]?
        public var statsFilter: String?
        public var cursor: String?
        public var pageSize: Int64?

        public init(
            id: [String]? = nil,
            name: String? = nil,
            nameContains: String? = nil,
            referenceDatasetId: [String]? = nil,
            type: [LangSmithContracts.API.V2.Sessions.Request.ListQuery.TypeValue]? = nil,
            tagValueId: [String]? = nil,
            metadata: String? = nil,
            filter: String? = nil,
            sortBy: LangSmithContracts.API.V2.Sessions.Request.ListQuery.SortBy? = nil,
            sortOrder: LangSmithContracts.API.V2.Sessions.Request.ListQuery.SortOrder? = nil,
            sortByFeedbackKey: String? = nil,
            sortByFeedbackSource: LangSmithContracts.API.V2.Sessions.Request.ListQuery.SortByFeedbackSource? = nil,
            datasetVersion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            includeStats: Bool? = nil,
            includeFacets: Bool? = nil,
            useApproxStats: Bool? = nil,
            statsStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            statsSelect: [String]? = nil,
            statsFilter: String? = nil,
            cursor: String? = nil,
            pageSize: Int64? = nil
        ) {
            self.id = id
            self.name = name
            self.nameContains = nameContains
            self.referenceDatasetId = referenceDatasetId
            self.type = type
            self.tagValueId = tagValueId
            self.metadata = metadata
            self.filter = filter
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.sortByFeedbackKey = sortByFeedbackKey
            self.sortByFeedbackSource = sortByFeedbackSource
            self.datasetVersion = datasetVersion
            self.includeStats = includeStats
            self.includeFacets = includeFacets
            self.useApproxStats = useApproxStats
            self.statsStartTime = statsStartTime
            self.statsSelect = statsSelect
            self.statsFilter = statsFilter
            self.cursor = cursor
            self.pageSize = pageSize
        }
    }
}

extension LangSmithContracts.API.V2.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var upsert: Bool?

        public init(upsert: Bool? = nil) {
            self.upsert = upsert
        }
    }
}

extension LangSmithContracts.API.V2.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: LangSmithContracts.API.V2.Sessions.Request.Create.TypeValue
        public var defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var description: String?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var evaluatorKeys: [String]?
        public var extra: JSON?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var kickedOffBy: String?
        public var longlivedTtlDays: Int64?
        public var name: String?
        public var numExamples: Int64?
        public var numRepetitions: Int64?
        public var referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tagValueIds: [String]?
        public var traceTier: LangSmithContracts.API.V2.Sessions.Request.Create.TraceTier?

        public init(
            type: LangSmithContracts.API.V2.Sessions.Request.Create.TypeValue,
            defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            description: String? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            evaluatorKeys: [String]? = nil,
            extra: JSON? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            kickedOffBy: String? = nil,
            longlivedTtlDays: Int64? = nil,
            name: String? = nil,
            numExamples: Int64? = nil,
            numRepetitions: Int64? = nil,
            referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tagValueIds: [String]? = nil,
            traceTier: LangSmithContracts.API.V2.Sessions.Request.Create.TraceTier? = nil
        ) {
            self.type = type
            self.defaultDatasetId = defaultDatasetId
            self.description = description
            self.endTime = endTime
            self.evaluatorKeys = evaluatorKeys
            self.extra = extra
            self.id = id
            self.kickedOffBy = kickedOffBy
            self.longlivedTtlDays = longlivedTtlDays
            self.name = name
            self.numExamples = numExamples
            self.numRepetitions = numRepetitions
            self.referenceDatasetId = referenceDatasetId
            self.startTime = startTime
            self.tagValueIds = tagValueIds
            self.traceTier = traceTier
        }
    }
}

extension LangSmithContracts.API.V2.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.sessionIds = sessionIds
        }
    }
}

extension LangSmithContracts.API.V2.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeStats: Bool?
        public var statsStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(includeStats: Bool? = nil, statsStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.includeStats = includeStats
            self.statsStartTime = statsStartTime
        }
    }
}

extension LangSmithContracts.API.V2.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var description: String?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var extra: JSON?
        public var longlivedTtlDays: Int64?
        public var name: String?
        public var traceTier: LangSmithContracts.API.V2.Sessions.Request.Update.TraceTier?

        public init(
            defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            description: String? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            extra: JSON? = nil,
            longlivedTtlDays: Int64? = nil,
            name: String? = nil,
            traceTier: LangSmithContracts.API.V2.Sessions.Request.Update.TraceTier? = nil
        ) {
            self.defaultDatasetId = defaultDatasetId
            self.description = description
            self.endTime = endTime
            self.extra = extra
            self.longlivedTtlDays = longlivedTtlDays
            self.name = name
            self.traceTier = traceTier
        }
    }
}

extension LangSmithContracts.API.V2.Sessions {
    public enum Reply {}
}

extension LangSmithContracts.API.V2.Sessions.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.Sessions.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Sessions.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Sessions.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Sessions.Request.ListQuery.SortByFeedbackSource {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Sessions.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case project = "PROJECT"
        case agent = "AGENT"
        case experiment = "EXPERIMENT"
    }
}

extension LangSmithContracts.API.V2.Sessions.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name = "NAME"
        case startTime = "START_TIME"
        case lastRunStartTime = "LAST_RUN_START_TIME"
        case errorRate = "ERROR_RATE"
        case latencyP50 = "LATENCY_P50"
        case latencyP99 = "LATENCY_P99"
        case feedback = "FEEDBACK"
    }
}

extension LangSmithContracts.API.V2.Sessions.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension LangSmithContracts.API.V2.Sessions.Request.ListQuery {
    public enum SortByFeedbackSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case run = "RUN"
        case session = "SESSION"
    }
}

extension LangSmithContracts.API.V2.Sessions.Request.Create.TraceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LONG_LIVED": .longLived
            case "SHORT_LIVED": .shortLived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .longLived: "LONG_LIVED"
        case .shortLived: "SHORT_LIVED"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Sessions.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT": .project
            case "AGENT": .agent
            case "EXPERIMENT": .experiment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .project: "PROJECT"
        case .agent: "AGENT"
        case .experiment: "EXPERIMENT"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Sessions.Request.Create {
    public enum TraceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longLived
        case shortLived
        case other(String)
    }
}

extension LangSmithContracts.API.V2.Sessions.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case agent
        case experiment
        case other(String)
    }
}

extension LangSmithContracts.API.V2.Sessions.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts.API.V2.Sessions.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts.API.V2.Sessions.Request.Update.TraceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LONG_LIVED": .longLived
            case "SHORT_LIVED": .shortLived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .longLived: "LONG_LIVED"
        case .shortLived: "SHORT_LIVED"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Sessions.Request.Update {
    public enum TraceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longLived
        case shortLived
        case other(String)
    }
}

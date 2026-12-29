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
public import Lang_Smith_Types_2

extension LangSmithContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var metadata: LangSmithContracts1.V1.Sessions.Metadata { get }
            var insights: LangSmithContracts1.V1.Sessions.Insights { get }
            var views: LangSmithContracts1.V1.Sessions.Views { get }
            var resolutions: LangSmithContracts1.V1.Sessions.Resolutions { get }
            func dashboard(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Sessions.Request.Dashboard
            ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsSection
            func get(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts1.V1.Sessions.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.TracerSession
            func update(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts1.V1.Sessions.Request.Update) async throws(LangSmith.Failure) -> LangSmith.TracerSession
            func delete(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts1.V1.Sessions.Reply.DeleteSessionIdHeaders, HTTP.Reply.Nothing>
            func list(_ query: LangSmithContracts1.V1.Sessions.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.TracerSession]
            func create(
                _ query: LangSmithContracts1.V1.Sessions.Request.CreateQuery,
                _ request: LangSmithContracts1.V1.Sessions.Request.Create
            ) async throws(LangSmith.Failure) -> LangSmith.TracerSession
            func delete(_ query: LangSmithContracts1.V1.Sessions.Request.DeleteQuery) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Sessions: HTTP.Interface {}

extension LangSmithContracts1.V1.Sessions.Dashboard: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "dashboard"
        HTTP.Body.json(LangSmithContracts1.V1.Sessions.Request.Dashboard.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/sessions/resolutions")
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts1.V1.Sessions.Request.GetQuery.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts1.V1.Sessions.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Sessions.DeleteSessionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts1.V1.Sessions.Reply.DeleteSessionIdHeaders>, HTTP.Reply.Nothing>, LangSmith.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts1.V1.Sessions.Reply.DeleteSessionIdHeaders.self), HTTP.Reply.Nothing()), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts1.V1.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sessions"
        HTTP.Query.form(LangSmithContracts1.V1.Sessions.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sessions"
        HTTP.Query.form(LangSmithContracts1.V1.Sessions.Request.CreateQuery.self)
        HTTP.Body.json(LangSmithContracts1.V1.Sessions.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Sessions.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sessions"
        HTTP.Query.form(LangSmithContracts1.V1.Sessions.Request.DeleteQuery.self).minimum(1, "session_ids") { $0.sessionIds.count }
    }
}

extension LangSmithContracts1.V1.Sessions {
    public enum Request {}
}

extension LangSmithContracts1.V1.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dashboard: Hashable, Sendable, JSON.Coded {
        public var timezone: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var stride: LangSmith.TimedeltaInput?
        public var omitData: Bool?
        public var groupBy: LangSmith.RunStatsGroupBy?

        public init(
            timezone: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            stride: LangSmith.TimedeltaInput? = nil,
            omitData: Bool? = nil,
            groupBy: LangSmith.RunStatsGroupBy? = nil
        ) {
            self.timezone = timezone
            self.startTime = startTime
            self.endTime = endTime
            self.stride = stride
            self.omitData = omitData
            self.groupBy = groupBy
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Request {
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

extension LangSmithContracts1.V1.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var extra: JSON?
        public var traceTier: LangSmithContracts1.V1.Sessions.Request.Update.TraceTier?
        public var longlivedTtlDays: Int64?

        public init(
            name: String? = nil,
            description: String? = nil,
            defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            extra: JSON? = nil,
            traceTier: LangSmithContracts1.V1.Sessions.Request.Update.TraceTier? = nil,
            longlivedTtlDays: Int64? = nil
        ) {
            self.name = name
            self.description = description
            self.defaultDatasetId = defaultDatasetId
            self.endTime = endTime
            self.extra = extra
            self.traceTier = traceTier
            self.longlivedTtlDays = longlivedTtlDays
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var referenceFree: Bool?
        public var referenceDataset: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var name: String?
        public var nameContains: String?
        public var datasetVersion: String?
        public var sortBy: LangSmithContracts1.V1.Sessions.Request.ListQuery.SortBy?
        public var sortByDesc: Bool?
        public var metadata: String?
        public var sortByFeedbackKey: String?
        public var sortByFeedbackSource: LangSmithContracts1.V1.Sessions.Request.ListQuery.SortByFeedbackSource?
        public var offset: Int64?
        public var limit: Int64?
        public var tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var facets: Bool?
        public var filter: String?
        public var includeStats: Bool?
        public var useApproxStats: Bool?
        public var statsStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var statsSelect: [String]?
        public var statsFilter: String?

        public init(
            referenceFree: Bool? = nil,
            referenceDataset: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            name: String? = nil,
            nameContains: String? = nil,
            datasetVersion: String? = nil,
            sortBy: LangSmithContracts1.V1.Sessions.Request.ListQuery.SortBy? = nil,
            sortByDesc: Bool? = nil,
            metadata: String? = nil,
            sortByFeedbackKey: String? = nil,
            sortByFeedbackSource: LangSmithContracts1.V1.Sessions.Request.ListQuery.SortByFeedbackSource? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            facets: Bool? = nil,
            filter: String? = nil,
            includeStats: Bool? = nil,
            useApproxStats: Bool? = nil,
            statsStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            statsSelect: [String]? = nil,
            statsFilter: String? = nil
        ) {
            self.referenceFree = referenceFree
            self.referenceDataset = referenceDataset
            self.id = id
            self.name = name
            self.nameContains = nameContains
            self.datasetVersion = datasetVersion
            self.sortBy = sortBy
            self.sortByDesc = sortByDesc
            self.metadata = metadata
            self.sortByFeedbackKey = sortByFeedbackKey
            self.sortByFeedbackSource = sortByFeedbackSource
            self.offset = offset
            self.limit = limit
            self.tagValueId = tagValueId
            self.facets = facets
            self.filter = filter
            self.includeStats = includeStats
            self.useApproxStats = useApproxStats
            self.statsStartTime = statsStartTime
            self.statsSelect = statsSelect
            self.statsFilter = statsFilter
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var upsert: Bool?

        public init(upsert: Bool? = nil) {
            self.upsert = upsert
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var extra: JSON?
        public var name: String?
        public var description: String?
        public var defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var traceTier: LangSmithContracts1.V1.Sessions.Request.Create.TraceTier?
        public var longlivedTtlDays: Int64?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var numExamples: Int64?
        public var numRepetitions: Int64?
        public var evaluatorKeys: [String]?
        public var kickedOffBy: String?

        public init(
            tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            extra: JSON? = nil,
            name: String? = nil,
            description: String? = nil,
            defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            traceTier: LangSmithContracts1.V1.Sessions.Request.Create.TraceTier? = nil,
            longlivedTtlDays: Int64? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            numExamples: Int64? = nil,
            numRepetitions: Int64? = nil,
            evaluatorKeys: [String]? = nil,
            kickedOffBy: String? = nil
        ) {
            self.tagValueIds = tagValueIds
            self.startTime = startTime
            self.endTime = endTime
            self.extra = extra
            self.name = name
            self.description = description
            self.defaultDatasetId = defaultDatasetId
            self.referenceDatasetId = referenceDatasetId
            self.traceTier = traceTier
            self.longlivedTtlDays = longlivedTtlDays
            self.id = id
            self.numExamples = numExamples
            self.numRepetitions = numRepetitions
            self.evaluatorKeys = evaluatorKeys
            self.kickedOffBy = kickedOffBy
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.sessionIds = sessionIds
        }
    }
}

extension LangSmithContracts1.V1.Sessions {
    public enum Reply {}
}

extension LangSmithContracts1.V1.Sessions.Reply {
    public struct DeleteSessionIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Request.Update.TraceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "longlived": .longlived
            case "shortlived": .shortlived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .longlived: "longlived"
        case .shortlived: "shortlived"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Request.Update {
    public enum TraceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longlived
        case shortlived
        case other(String)
    }
}

extension LangSmithContracts1.V1.Sessions.Reply.DeleteSessionIdHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts1.V1.Sessions.Reply.DeleteSessionIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Sessions.Request.ListQuery.SortByFeedbackSource {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Sessions.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case startTime = "start_time"
        case lastRunStartTime = "last_run_start_time"
        case latencyP50 = "latency_p50"
        case latencyP99 = "latency_p99"
        case errorRate = "error_rate"
        case feedback
    }
}

extension LangSmithContracts1.V1.Sessions.Request.ListQuery {
    public enum SortByFeedbackSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case session
        case run
    }
}

extension LangSmithContracts1.V1.Sessions.Request.Create.TraceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "longlived": .longlived
            case "shortlived": .shortlived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .longlived: "longlived"
        case .shortlived: "shortlived"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Request.Create {
    public enum TraceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longlived
        case shortlived
        case other(String)
    }
}

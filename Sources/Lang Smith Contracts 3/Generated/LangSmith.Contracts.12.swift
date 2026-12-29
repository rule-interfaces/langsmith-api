public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1.Charts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Section: Section.Interface, Sendable {
        public protocol Interface {
            var clone: LangSmithContracts3.V1.Charts.Section.Clone { get }
            func list(_ query: LangSmithContracts3.V1.Charts.Section.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.CustomChartsSectionResponse]
            func create(
                _ query: LangSmithContracts3.V1.Charts.Section.Request.CreateQuery,
                _ request: LangSmithContracts3.V1.Charts.Section.Request.Create
            ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsSectionResponse
            func get(
                sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts3.V1.Charts.Section.Request.GetQuery,
                _ request: LangSmithContracts3.V1.Charts.Section.Request.Get
            ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsSection
            func update(
                sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts3.V1.Charts.Section.Request.UpdateQuery,
                _ request: LangSmithContracts3.V1.Charts.Section.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsSectionResponse
            func delete(sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts3.V1.Charts.Section.Request.DeleteQuery) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.Charts.Section: HTTP.Interface {}

extension LangSmithContracts3.V1.Charts.Section.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/charts/section"
        HTTP.Query.form(LangSmithContracts3.V1.Charts.Section.Request.ListQuery.self)
    }
}

extension LangSmithContracts3.V1.Charts.Section.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/charts/section"
        HTTP.Query.form(LangSmithContracts3.V1.Charts.Section.Request.CreateQuery.self)
        HTTP.Body.json(LangSmithContracts3.V1.Charts.Section.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.Charts.Section.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("api/v1/charts/section/clone")
        "api/v1/charts/section"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts3.V1.Charts.Section.Request.GetQuery.self)
        HTTP.Body.json(LangSmithContracts3.V1.Charts.Section.Request.Get.self)
    }
}

extension LangSmithContracts3.V1.Charts.Section.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/charts/section"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts3.V1.Charts.Section.Request.UpdateQuery.self)
        HTTP.Body.json(LangSmithContracts3.V1.Charts.Section.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.Charts.Section.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/charts/section"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts3.V1.Charts.Section.Request.DeleteQuery.self)
    }
}

extension LangSmithContracts3.V1.Charts.Section {
    public enum Request {}
}

extension LangSmithContracts3.V1.Charts.Section.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var accessScope: LangSmithContracts3.V1.Charts.Section.Request.ListQuery.AccessScope?
        public var limit: Int64?
        public var offset: Int64?
        public var titleContains: String?
        public var ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var sortBy: String?
        public var sortByDesc: Bool?
        public var tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            accessScope: LangSmithContracts3.V1.Charts.Section.Request.ListQuery.AccessScope? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            titleContains: String? = nil,
            ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            sortBy: String? = nil,
            sortByDesc: Bool? = nil,
            tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.accessScope = accessScope
            self.limit = limit
            self.offset = offset
            self.titleContains = titleContains
            self.ids = ids
            self.sortBy = sortBy
            self.sortByDesc = sortByDesc
            self.tagValueId = tagValueId
        }
    }
}

extension LangSmithContracts3.V1.Charts.Section.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var accessScope: LangSmithContracts3.V1.Charts.Section.Request.CreateQuery.AccessScope?

        public init(accessScope: LangSmithContracts3.V1.Charts.Section.Request.CreateQuery.AccessScope? = nil) {
            self.accessScope = accessScope
        }
    }
}

extension LangSmithContracts3.V1.Charts.Section.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var description: String?
        public var index: Int64?

        public init(title: String, description: String? = nil, index: Int64? = nil) {
            self.title = title
            self.description = description
            self.index = index
        }
    }
}

extension LangSmithContracts3.V1.Charts.Section.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var accessScope: LangSmithContracts3.V1.Charts.Section.Request.GetQuery.AccessScope?

        public init(accessScope: LangSmithContracts3.V1.Charts.Section.Request.GetQuery.AccessScope? = nil) {
            self.accessScope = accessScope
        }
    }
}

extension LangSmithContracts3.V1.Charts.Section.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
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

extension LangSmithContracts3.V1.Charts.Section.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var accessScope: LangSmithContracts3.V1.Charts.Section.Request.UpdateQuery.AccessScope?

        public init(accessScope: LangSmithContracts3.V1.Charts.Section.Request.UpdateQuery.AccessScope? = nil) {
            self.accessScope = accessScope
        }
    }
}

extension LangSmithContracts3.V1.Charts.Section.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var description: String?
        public var index: Int64?
        public var layout: LangSmith.DashboardLayoutInput?

        public init(title: String? = nil, description: String? = nil, index: Int64? = nil, layout: LangSmith.DashboardLayoutInput? = nil) {
            self.title = title
            self.description = description
            self.index = index
            self.layout = layout
        }
    }
}

extension LangSmithContracts3.V1.Charts.Section.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var accessScope: LangSmithContracts3.V1.Charts.Section.Request.DeleteQuery.AccessScope?

        public init(accessScope: LangSmithContracts3.V1.Charts.Section.Request.DeleteQuery.AccessScope? = nil) {
            self.accessScope = accessScope
        }
    }
}

extension LangSmithContracts3.V1.Charts.Section.Request.ListQuery.AccessScope {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Charts.Section.Request.ListQuery {
    public enum AccessScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case organization
        case workspace
    }
}

extension LangSmithContracts3.V1.Charts.Section.Request.CreateQuery.AccessScope {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Charts.Section.Request.CreateQuery {
    public enum AccessScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case organization
        case workspace
    }
}

extension LangSmithContracts3.V1.Charts.Section.Request.GetQuery.AccessScope {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Charts.Section.Request.GetQuery {
    public enum AccessScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case organization
        case workspace
    }
}

extension LangSmithContracts3.V1.Charts.Section.Request.UpdateQuery.AccessScope {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Charts.Section.Request.UpdateQuery {
    public enum AccessScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case organization
        case workspace
    }
}

extension LangSmithContracts3.V1.Charts.Section.Request.DeleteQuery.AccessScope {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Charts.Section.Request.DeleteQuery {
    public enum AccessScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case organization
        case workspace
    }
}

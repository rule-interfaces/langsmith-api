public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.Public.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comparative: Comparative.Interface, Sendable {
        public protocol Interface {
            func list(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.Public.Datasets.Comparative.Request.ListQuery
            ) async throws(LangSmith.Failure) -> [LangSmith.PublicComparativeExperiment]
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Comparative: HTTP.Interface {}

extension LangSmithContracts2.V1.Public.Datasets.Comparative.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/public"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "datasets/comparative"
        HTTP.Query.form(LangSmithContracts2.V1.Public.Datasets.Comparative.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Comparative {
    public enum Request {}
}

extension LangSmithContracts2.V1.Public.Datasets.Comparative.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var nameContains: String?
        public var offset: Int64?
        public var limit: Int64?
        public var sortBy: LangSmithContracts2.V1.Public.Datasets.Comparative.Request.ListQuery.SortBy?
        public var sortByDesc: Bool?

        public init(
            name: String? = nil,
            nameContains: String? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            sortBy: LangSmithContracts2.V1.Public.Datasets.Comparative.Request.ListQuery.SortBy? = nil,
            sortByDesc: Bool? = nil
        ) {
            self.name = name
            self.nameContains = nameContains
            self.offset = offset
            self.limit = limit
            self.sortBy = sortBy
            self.sortByDesc = sortByDesc
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Comparative.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Public.Datasets.Comparative.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
    }
}

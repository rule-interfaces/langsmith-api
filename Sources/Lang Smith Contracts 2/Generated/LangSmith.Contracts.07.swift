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

extension LangSmithContracts2.V1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Stream: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.Stream.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/datasets/stream"
        HTTP.Query.form(LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Stream {
    public enum Request {}
}

extension LangSmithContracts2.V1.Datasets.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var dataType: LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType?
        public var name: String?
        public var nameContains: String?
        public var metadata: String?
        public var offset: Int64?
        public var limit: Int64?
        public var sortBy: LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.SortBy?
        public var sortByDesc: Bool?
        public var tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var excludeCorrectionsDatasets: Bool?

        public init(
            id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            dataType: LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType? = nil,
            name: String? = nil,
            nameContains: String? = nil,
            metadata: String? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            sortBy: LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.SortBy? = nil,
            sortByDesc: Bool? = nil,
            tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            excludeCorrectionsDatasets: Bool? = nil
        ) {
            self.id = id
            self.dataType = dataType
            self.name = name
            self.nameContains = nameContains
            self.metadata = metadata
            self.offset = offset
            self.limit = limit
            self.sortBy = sortBy
            self.sortByDesc = sortByDesc
            self.tagValueId = tagValueId
            self.excludeCorrectionsDatasets = excludeCorrectionsDatasets
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType.List {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType.Choice {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType {
    public static var fields: LangSmith.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = LangSmith.read(Form.Repeated(LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType.List.fields), node) { return .list(value) }
                if let value = LangSmith.read(LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType.Choice.fields, node) { return .choice(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType.List.fields).serialize(value, into: &node)
                case .choice(let value): try LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType.Choice.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case kv
        case llm
        case chat
    }
}

extension LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case kv
        case llm
        case chat
    }
}

extension LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery {
    public indirect enum DataType: Hashable, Sendable, Form.Coded {
        case list([LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType.List])
        case choice(LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery.DataType.Choice)
    }
}

extension LangSmithContracts2.V1.Datasets.Stream.Request.GetQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case lastSessionStartTime = "last_session_start_time"
        case exampleCount = "example_count"
        case sessionCount = "session_count"
        case modifiedAt = "modified_at"
    }
}

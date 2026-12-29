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
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts2.V1.Public {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Examples: Examples.Interface, Sendable {
        public protocol Interface {
            var count: LangSmithContracts2.V1.Public.Examples.Count { get }
            func list(shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts2.V1.Public.Examples.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.Example]
        }
    }
}

extension LangSmithContracts2.V1.Public.Examples: HTTP.Interface {}

extension LangSmithContracts2.V1.Public.Examples.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/public"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "examples"
        HTTP.Query.form(LangSmithContracts2.V1.Public.Examples.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Public.Examples {
    public enum Request {}
}

extension LangSmithContracts2.V1.Public.Examples.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var asOf: LangSmithContracts2.V1.Public.Examples.Request.ListQuery.AsOf?
        public var metadata: String?
        public var offset: Int64?
        public var limit: Int64?
        public var select: [LangSmithContracts2.V1.Public.Examples.Request.ListQuery.Select]?
        public var filter: String?

        public init(
            id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            asOf: LangSmithContracts2.V1.Public.Examples.Request.ListQuery.AsOf? = nil,
            metadata: String? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            select: [LangSmithContracts2.V1.Public.Examples.Request.ListQuery.Select]? = nil,
            filter: String? = nil
        ) {
            self.id = id
            self.asOf = asOf
            self.metadata = metadata
            self.offset = offset
            self.limit = limit
            self.select = select
            self.filter = filter
        }
    }
}

extension LangSmithContracts2.V1.Public.Examples.Request.ListQuery.AsOf {
    public static var fields: LangSmith.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = LangSmith.read(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields, node) { return .dateTime(value) }
                if let value = LangSmith.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Public.Examples.Request.ListQuery.Select {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Public.Examples.Request.ListQuery {
    public indirect enum AsOf: Hashable, Sendable, Form.Coded {
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case text(String)
        case other(String)
    }
}

extension LangSmithContracts2.V1.Public.Examples.Request.ListQuery {
    public enum Select: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case createdAt = "created_at"
        case modifiedAt = "modified_at"
        case name
        case datasetId = "dataset_id"
        case sourceRunId = "source_run_id"
        case sourceSessionId = "source_session_id"
        case sourceRunStartTime = "source_run_start_time"
        case sourceTraceId = "source_trace_id"
        case sourceThreadId = "source_thread_id"
        case metadata
        case inputs
        case outputs
        case attachmentUrls = "attachment_urls"
    }
}

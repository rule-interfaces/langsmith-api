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

extension LangSmithContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Examples: Examples.Interface, Sendable {
        public protocol Interface {
            var count: LangSmithContracts2.V1.Examples.Count { get }
            var bulk: LangSmithContracts2.V1.Examples.Bulk { get }
            var upload: LangSmithContracts2.V1.Examples.Upload { get }
            var validate: LangSmithContracts2.V1.Examples.Validate { get }
            func get(exampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts2.V1.Examples.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.Example
            func update(exampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts2.V1.Examples.Request.Update) async throws(LangSmith.Failure) -> JSON
            func delete(exampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
            func list(_ query: LangSmithContracts2.V1.Examples.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.Example]
            func create(_ request: LangSmithContracts2.V1.Examples.Request.Create) async throws(LangSmith.Failure) -> LangSmith.Example
            func delete(_ query: LangSmithContracts2.V1.Examples.Request.DeleteQuery) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Examples: HTTP.Interface {}

extension LangSmithContracts2.V1.Examples.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/examples/count")
        "api/v1/examples"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts2.V1.Examples.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.Examples.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("api/v1/examples/bulk")
        "api/v1/examples"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts2.V1.Examples.Request.Update.self)
    }
}

extension LangSmithContracts2.V1.Examples.DeleteExampleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/examples"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts2.V1.Examples.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/examples"
        HTTP.Query.form(LangSmithContracts2.V1.Examples.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Examples.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/examples"
        HTTP.Body.json(LangSmithContracts2.V1.Examples.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Examples.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/examples"
        HTTP.Query.form(LangSmithContracts2.V1.Examples.Request.DeleteQuery.self).minimum(1, "example_ids") { $0.exampleIds.count }
    }
}

extension LangSmithContracts2.V1.Examples {
    public enum Request {}
}

extension LangSmithContracts2.V1.Examples.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var asOf: LangSmithContracts2.V1.Examples.Request.GetQuery.AsOf?
        public var dataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(asOf: LangSmithContracts2.V1.Examples.Request.GetQuery.AsOf? = nil, dataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.asOf = asOf
            self.dataset = dataset
        }
    }
}

extension LangSmithContracts2.V1.Examples.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var inputs: JSON?
        public var outputs: JSON?
        public var attachmentsOperations: LangSmith.AttachmentsOperations?
        public var metadata: JSON?
        public var split: LangSmithContracts2.V1.Examples.Request.Update.Split?
        public var overwrite: Bool?

        public init(
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            inputs: JSON? = nil,
            outputs: JSON? = nil,
            attachmentsOperations: LangSmith.AttachmentsOperations? = nil,
            metadata: JSON? = nil,
            split: LangSmithContracts2.V1.Examples.Request.Update.Split? = nil,
            overwrite: Bool? = nil
        ) {
            self.datasetId = datasetId
            self.inputs = inputs
            self.outputs = outputs
            self.attachmentsOperations = attachmentsOperations
            self.metadata = metadata
            self.split = split
            self.overwrite = overwrite
        }
    }
}

extension LangSmithContracts2.V1.Examples.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var asOf: LangSmithContracts2.V1.Examples.Request.ListQuery.AsOf?
        public var metadata: String?
        public var fullTextContains: [String]?
        public var splits: [String]?
        public var dataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var offset: Int64?
        public var limit: Int64?
        public var order: LangSmithContracts2.V1.Examples.Request.ListQuery.Order?
        public var randomSeed: Double?
        public var select: [LangSmithContracts2.V1.Examples.Request.ListQuery.Select]?
        public var excludeDefaultFields: Bool?
        public var descending: Bool?
        public var filter: String?

        public init(
            id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            asOf: LangSmithContracts2.V1.Examples.Request.ListQuery.AsOf? = nil,
            metadata: String? = nil,
            fullTextContains: [String]? = nil,
            splits: [String]? = nil,
            dataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            order: LangSmithContracts2.V1.Examples.Request.ListQuery.Order? = nil,
            randomSeed: Double? = nil,
            select: [LangSmithContracts2.V1.Examples.Request.ListQuery.Select]? = nil,
            excludeDefaultFields: Bool? = nil,
            descending: Bool? = nil,
            filter: String? = nil
        ) {
            self.id = id
            self.asOf = asOf
            self.metadata = metadata
            self.fullTextContains = fullTextContains
            self.splits = splits
            self.dataset = dataset
            self.offset = offset
            self.limit = limit
            self.order = order
            self.randomSeed = randomSeed
            self.select = select
            self.excludeDefaultFields = excludeDefaultFields
            self.descending = descending
            self.filter = filter
        }
    }
}

extension LangSmithContracts2.V1.Examples.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var outputs: JSON?
        public var sourceRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceRunStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sourceTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: JSON?
        public var inputs: JSON?
        public var split: LangSmithContracts2.V1.Examples.Request.Create.Split?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var useSourceRunIo: Bool?
        public var useSourceRunAttachments: [String]?
        public var useLegacyMessageFormat: Bool?
        public var createdAt: String?
        public var referenceOutputs: JSON?

        public init(
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            outputs: JSON? = nil,
            sourceRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceRunStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sourceTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: JSON? = nil,
            inputs: JSON? = nil,
            split: LangSmithContracts2.V1.Examples.Request.Create.Split? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            useSourceRunIo: Bool? = nil,
            useSourceRunAttachments: [String]? = nil,
            useLegacyMessageFormat: Bool? = nil,
            createdAt: String? = nil,
            referenceOutputs: JSON? = nil
        ) {
            self.datasetId = datasetId
            self.outputs = outputs
            self.sourceRunId = sourceRunId
            self.sourceSessionId = sourceSessionId
            self.sourceRunStartTime = sourceRunStartTime
            self.sourceTraceId = sourceTraceId
            self.metadata = metadata
            self.inputs = inputs
            self.split = split
            self.id = id
            self.useSourceRunIo = useSourceRunIo
            self.useSourceRunAttachments = useSourceRunAttachments
            self.useLegacyMessageFormat = useLegacyMessageFormat
            self.createdAt = createdAt
            self.referenceOutputs = referenceOutputs
        }
    }
}

extension LangSmithContracts2.V1.Examples.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var exampleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(exampleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.exampleIds = exampleIds
        }
    }
}

extension LangSmithContracts2.V1.Examples.Request.GetQuery.AsOf {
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

extension LangSmithContracts2.V1.Examples.Request.GetQuery {
    public indirect enum AsOf: Hashable, Sendable, Form.Coded {
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case text(String)
        case other(String)
    }
}

extension LangSmithContracts2.V1.Examples.Request.Update.Split {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Examples.Request.Update {
    public enum Split: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmithContracts2.V1.Examples.Request.ListQuery.AsOf {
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

extension LangSmithContracts2.V1.Examples.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Examples.Request.ListQuery.Select {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Examples.Request.ListQuery {
    public indirect enum AsOf: Hashable, Sendable, Form.Coded {
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case text(String)
        case other(String)
    }
}

extension LangSmithContracts2.V1.Examples.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case recent
        case random
        case recentlyCreated = "recently_created"
        case id
    }
}

extension LangSmithContracts2.V1.Examples.Request.ListQuery {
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

extension LangSmithContracts2.V1.Examples.Request.Create.Split {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Examples.Request.Create {
    public enum Split: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}

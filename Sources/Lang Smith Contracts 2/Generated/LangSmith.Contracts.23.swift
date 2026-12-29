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
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var stream: LangSmithContracts2.V1.Datasets.Stream { get }
            var upload: LangSmithContracts2.V1.Datasets.Upload { get }
            var uploadExperiment: LangSmithContracts2.V1.Datasets.UploadExperiment { get }
            var versions: LangSmithContracts2.V1.Datasets.Versions { get }
            var version: LangSmithContracts2.V1.Datasets.Version { get }
            var tags: LangSmithContracts2.V1.Datasets.Tags { get }
            var openai: LangSmithContracts2.V1.Datasets.Openai { get }
            var openaiFt: LangSmithContracts2.V1.Datasets.OpenaiFt { get }
            var csv: LangSmithContracts2.V1.Datasets.Csv { get }
            var jsonl: LangSmithContracts2.V1.Datasets.Jsonl { get }
            var share: LangSmithContracts2.V1.Datasets.Share { get }
            var comparative: LangSmithContracts2.V1.Datasets.Comparative { get }
            var clone: LangSmithContracts2.V1.Datasets.Clone { get }
            var splits: LangSmithContracts2.V1.Datasets.Splits { get }
            var studioExperiment: LangSmithContracts2.V1.Datasets.StudioExperiment { get }
            func list(_ query: LangSmithContracts2.V1.Datasets.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.Dataset]
            func create(_ request: LangSmithContracts2.V1.Datasets.Request.Create) async throws(LangSmith.Failure) -> LangSmith.Dataset
            func delete(_ query: LangSmithContracts2.V1.Datasets.Request.DeleteQuery) async throws(LangSmith.Failure) -> JSON
            func get(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.Dataset
            func update(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts2.V1.Datasets.Request.Update
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts2.V1.Datasets.Reply.UpdateHeaders, LangSmith.DatasetForUpdate>
            func delete(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
            func runs(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.Datasets.Request.RunsQuery,
                _ request: LangSmithContracts2.V1.Datasets.Request.Runs
            ) async throws(LangSmith.Failure) -> [LangSmith.ExampleWithRunsCH]?
            func generate(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts2.V1.Datasets.Request.Generate) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Datasets: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/datasets"
        HTTP.Query.form(LangSmithContracts2.V1.Datasets.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/datasets"
        HTTP.Body.json(LangSmithContracts2.V1.Datasets.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Datasets.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/datasets"
        HTTP.Query.form(LangSmithContracts2.V1.Datasets.Request.DeleteQuery.self).minimum(1, "dataset_ids") { $0.datasetIds.count }
    }
}

extension LangSmithContracts2.V1.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/datasets/stream")
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts2.V1.Datasets.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts2.V1.Datasets.Reply.UpdateHeaders>, HTTP.Reply.JSON<LangSmith.DatasetForUpdate.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts2.V1.Datasets.Reply.UpdateHeaders.self), HTTP.Reply.JSON(LangSmith.DatasetForUpdate.coder)), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts2.V1.Datasets.DeleteDatasetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Runs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Query.form(LangSmithContracts2.V1.Datasets.Request.RunsQuery.self)
        HTTP.Body.json(LangSmithContracts2.V1.Datasets.Request.Runs.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Generate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "generate"
        HTTP.Body.json(LangSmithContracts2.V1.Datasets.Request.Generate.self)
    }
}

extension LangSmithContracts2.V1.Datasets {
    public enum Request {}
}

extension LangSmithContracts2.V1.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var dataType: LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType?
        public var name: String?
        public var nameContains: String?
        public var metadata: String?
        public var offset: Int64?
        public var limit: Int64?
        public var sortBy: LangSmithContracts2.V1.Datasets.Request.ListQuery.SortBy?
        public var sortByDesc: Bool?
        public var tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var excludeCorrectionsDatasets: Bool?
        public var exclude: [String]?

        public init(
            id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            dataType: LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType? = nil,
            name: String? = nil,
            nameContains: String? = nil,
            metadata: String? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            sortBy: LangSmithContracts2.V1.Datasets.Request.ListQuery.SortBy? = nil,
            sortByDesc: Bool? = nil,
            tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            excludeCorrectionsDatasets: Bool? = nil,
            exclude: [String]? = nil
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
            self.exclude = exclude
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var description: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var inputsSchemaDefinition: JSON?
        public var outputsSchemaDefinition: JSON?
        public var externallyManaged: Bool?
        public var transformations: [LangSmith.DatasetTransformation]?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var extra: JSON?
        public var dataType: LangSmithContracts2.V1.Datasets.Request.Create.DataType?

        public init(
            name: String,
            tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inputsSchemaDefinition: JSON? = nil,
            outputsSchemaDefinition: JSON? = nil,
            externallyManaged: Bool? = nil,
            transformations: [LangSmith.DatasetTransformation]? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            extra: JSON? = nil,
            dataType: LangSmithContracts2.V1.Datasets.Request.Create.DataType? = nil
        ) {
            self.name = name
            self.tagValueIds = tagValueIds
            self.description = description
            self.createdAt = createdAt
            self.inputsSchemaDefinition = inputsSchemaDefinition
            self.outputsSchemaDefinition = outputsSchemaDefinition
            self.externallyManaged = externallyManaged
            self.transformations = transformations
            self.id = id
            self.extra = extra
            self.dataType = dataType
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.datasetIds = datasetIds
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var inputsSchemaDefinition: JSON?
        public var outputsSchemaDefinition: JSON?
        public var patchExamples: [String: LangSmith.ExampleUpdate]?
        public var transformations: [LangSmith.DatasetTransformation]?
        public var metadata: JSON?
        public var baselineExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            name: String? = nil,
            description: String? = nil,
            inputsSchemaDefinition: JSON? = nil,
            outputsSchemaDefinition: JSON? = nil,
            patchExamples: [String: LangSmith.ExampleUpdate]? = nil,
            transformations: [LangSmith.DatasetTransformation]? = nil,
            metadata: JSON? = nil,
            baselineExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.name = name
            self.description = description
            self.inputsSchemaDefinition = inputsSchemaDefinition
            self.outputsSchemaDefinition = outputsSchemaDefinition
            self.patchExamples = patchExamples
            self.transformations = transformations
            self.metadata = metadata
            self.baselineExperimentId = baselineExperimentId
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RunsQuery: Hashable, Sendable, Form.Coded {
        public var format: String?

        public init(format: String? = nil) {
            self.format = format
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Runs: Hashable, Sendable, JSON.Coded {
        public var sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var offset: Int64?
        public var limit: Int64?
        public var preview: Bool?
        public var comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sortParams: LangSmith.SortParamsForRunsComparisonView?
        public var filters: [String: [String]]?
        public var exampleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var includeAnnotatorDetail: Bool?

        public init(
            sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            offset: Int64? = nil,
            limit: Int64? = nil,
            preview: Bool? = nil,
            comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sortParams: LangSmith.SortParamsForRunsComparisonView? = nil,
            filters: [String: [String]]? = nil,
            exampleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            includeAnnotatorDetail: Bool? = nil
        ) {
            self.sessionIds = sessionIds
            self.offset = offset
            self.limit = limit
            self.preview = preview
            self.comparativeExperimentId = comparativeExperimentId
            self.sortParams = sortParams
            self.filters = filters
            self.exampleIds = exampleIds
            self.includeAnnotatorDetail = includeAnnotatorDetail
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Generate: Hashable, Sendable, JSON.Coded {
        public var numExamples: Int64
        public var exampleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(numExamples: Int64, exampleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) {
            self.numExamples = numExamples
            self.exampleIds = exampleIds
        }
    }
}

extension LangSmithContracts2.V1.Datasets {
    public enum Reply {}
}

extension LangSmithContracts2.V1.Datasets.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xUpdatedExamplesCount: Int64?

        public init(xUpdatedExamplesCount: Int64? = nil) {
            self.xUpdatedExamplesCount = xUpdatedExamplesCount
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType.List {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType.Choice {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType {
    public static var fields: LangSmith.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = LangSmith.read(Form.Repeated(LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType.List.fields), node) { return .list(value) }
                if let value = LangSmith.read(LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType.Choice.fields, node) { return .choice(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType.List.fields).serialize(value, into: &node)
                case .choice(let value): try LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType.Choice.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case kv
        case llm
        case chat
    }
}

extension LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case kv
        case llm
        case chat
    }
}

extension LangSmithContracts2.V1.Datasets.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Datasets.Request.ListQuery {
    public indirect enum DataType: Hashable, Sendable, Form.Coded {
        case list([LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType.List])
        case choice(LangSmithContracts2.V1.Datasets.Request.ListQuery.DataType.Choice)
    }
}

extension LangSmithContracts2.V1.Datasets.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case lastSessionStartTime = "last_session_start_time"
        case exampleCount = "example_count"
        case sessionCount = "session_count"
        case modifiedAt = "modified_at"
    }
}

extension LangSmithContracts2.V1.Datasets.Request.Create.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "kv": .kv
            case "llm": .llm
            case "chat": .chat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kv: "kv"
        case .llm: "llm"
        case .chat: "chat"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Request.Create {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kv
        case llm
        case chat
        case other(String)
    }
}

extension LangSmithContracts2.V1.Datasets.Reply.UpdateHeaders {
    public static var names: [String] { ["X-Updated-Examples-Count"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xUpdatedExamplesCount: values.xUpdatedExamplesCount)
    }

    public var values: Values { .init(xUpdatedExamplesCount: xUpdatedExamplesCount) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts2.V1.Datasets.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Updated-Examples-Count")
        public var xUpdatedExamplesCount: Int64?

        public init(xUpdatedExamplesCount: Int64? = nil) {
            self.xUpdatedExamplesCount = xUpdatedExamplesCount
        }
    }
}

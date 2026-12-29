public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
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
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.Public.Datasets.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.ListPublicDatasetRunsResponse
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Query: HTTP.Interface {}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Query.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/public"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "datasets/runs/query"
        HTTP.Body.json(LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Query {
    public enum RequestValues {}
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var trace: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var parentRun: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var runType: LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.RunType?
        public var session: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var referenceExample: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var executionOrder: Int64?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Bool?
        public var query: String?
        public var filter: String?
        public var traceFilter: String?
        public var treeFilter: String?
        public var isRoot: Bool?
        public var dataSourceType: LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.DataSourceType?
        public var skipPagination: Bool?
        public var searchFilter: String?
        public var useExperimentalSearch: Bool?
        public var cursor: String?
        public var limit: Int64?
        public var select: [LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.Select]?
        public var order: LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.Order?
        public var skipPrevCursor: Bool?

        public init(
            id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            trace: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            parentRun: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            runType: LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.RunType? = nil,
            session: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            referenceExample: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            executionOrder: Int64? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Bool? = nil,
            query: String? = nil,
            filter: String? = nil,
            traceFilter: String? = nil,
            treeFilter: String? = nil,
            isRoot: Bool? = nil,
            dataSourceType: LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.DataSourceType? = nil,
            skipPagination: Bool? = nil,
            searchFilter: String? = nil,
            useExperimentalSearch: Bool? = nil,
            cursor: String? = nil,
            limit: Int64? = nil,
            select: [LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.Select]? = nil,
            order: LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.Order? = nil,
            skipPrevCursor: Bool? = nil
        ) {
            self.id = id
            self.trace = trace
            self.parentRun = parentRun
            self.runType = runType
            self.session = session
            self.referenceExample = referenceExample
            self.executionOrder = executionOrder
            self.startTime = startTime
            self.endTime = endTime
            self.error = error
            self.query = query
            self.filter = filter
            self.traceFilter = traceFilter
            self.treeFilter = treeFilter
            self.isRoot = isRoot
            self.dataSourceType = dataSourceType
            self.skipPagination = skipPagination
            self.searchFilter = searchFilter
            self.useExperimentalSearch = useExperimentalSearch
            self.cursor = cursor
            self.limit = limit
            self.select = select
            self.order = order
            self.skipPrevCursor = skipPrevCursor
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.RunType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tool": .tool
            case "chain": .chain
            case "llm": .llm
            case "retriever": .retriever
            case "embedding": .embedding
            case "prompt": .prompt
            case "parser": .parser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tool: "tool"
        case .chain: "chain"
        case .llm: "llm"
        case .retriever: "retriever"
        case .embedding: "embedding"
        case .prompt: "prompt"
        case .parser: "parser"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.DataSourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "current": .current
            case "historical": .historical
            case "lite": .lite
            case "root_lite": .rootLite
            case "runs_feedbacks_rmt_wide": .runsFeedbacksRmtWide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .current: "current"
        case .historical: "historical"
        case .lite: "lite"
        case .rootLite: "root_lite"
        case .runsFeedbacksRmtWide: "runs_feedbacks_rmt_wide"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.Select {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "id": .id
            case "name": .name
            case "run_type": .runType
            case "start_time": .startTime
            case "end_time": .endTime
            case "status": .status
            case "error": .error
            case "extra": .extra
            case "events": .events
            case "inputs": .inputs
            case "inputs_preview": .inputsPreview
            case "inputs_s3_urls": .inputsS3Urls
            case "inputs_or_signed_url": .inputsOrSignedUrl
            case "outputs": .outputs
            case "outputs_preview": .outputsPreview
            case "outputs_s3_urls": .outputsS3Urls
            case "outputs_or_signed_url": .outputsOrSignedUrl
            case "s3_urls": .s3Urls
            case "error_or_signed_url": .errorOrSignedUrl
            case "events_or_signed_url": .eventsOrSignedUrl
            case "extra_or_signed_url": .extraOrSignedUrl
            case "serialized_or_signed_url": .serializedOrSignedUrl
            case "parent_run_id": .parentRunId
            case "manifest_id": .manifestId
            case "manifest_s3_id": .manifestS3Id
            case "manifest": .manifest
            case "session_id": .sessionId
            case "serialized": .serialized
            case "reference_example_id": .referenceExampleId
            case "reference_dataset_id": .referenceDatasetId
            case "total_tokens": .totalTokens
            case "prompt_tokens": .promptTokens
            case "prompt_token_details": .promptTokenDetails
            case "completion_tokens": .completionTokens
            case "completion_token_details": .completionTokenDetails
            case "total_cost": .totalCost
            case "prompt_cost": .promptCost
            case "prompt_cost_details": .promptCostDetails
            case "completion_cost": .completionCost
            case "completion_cost_details": .completionCostDetails
            case "price_model_id": .priceModelId
            case "first_token_time": .firstTokenTime
            case "trace_id": .traceId
            case "dotted_order": .dottedOrder
            case "last_queued_at": .lastQueuedAt
            case "feedback_stats": .feedbackStats
            case "child_run_ids": .childRunIds
            case "parent_run_ids": .parentRunIds
            case "tags": .tags
            case "in_dataset": .inDataset
            case "app_path": .appPath
            case "share_token": .shareToken
            case "trace_tier": .traceTier
            case "trace_first_received_at": .traceFirstReceivedAt
            case "ttl_seconds": .ttlSeconds
            case "trace_upgrade": .traceUpgrade
            case "thread_id": .threadId
            case "trace_min_max_start_time": .traceMinMaxStartTime
            case "messages": .messages
            case "inserted_at": .insertedAt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .id: "id"
        case .name: "name"
        case .runType: "run_type"
        case .startTime: "start_time"
        case .endTime: "end_time"
        case .status: "status"
        case .error: "error"
        case .extra: "extra"
        case .events: "events"
        case .inputs: "inputs"
        case .inputsPreview: "inputs_preview"
        case .inputsS3Urls: "inputs_s3_urls"
        case .inputsOrSignedUrl: "inputs_or_signed_url"
        case .outputs: "outputs"
        case .outputsPreview: "outputs_preview"
        case .outputsS3Urls: "outputs_s3_urls"
        case .outputsOrSignedUrl: "outputs_or_signed_url"
        case .s3Urls: "s3_urls"
        case .errorOrSignedUrl: "error_or_signed_url"
        case .eventsOrSignedUrl: "events_or_signed_url"
        case .extraOrSignedUrl: "extra_or_signed_url"
        case .serializedOrSignedUrl: "serialized_or_signed_url"
        case .parentRunId: "parent_run_id"
        case .manifestId: "manifest_id"
        case .manifestS3Id: "manifest_s3_id"
        case .manifest: "manifest"
        case .sessionId: "session_id"
        case .serialized: "serialized"
        case .referenceExampleId: "reference_example_id"
        case .referenceDatasetId: "reference_dataset_id"
        case .totalTokens: "total_tokens"
        case .promptTokens: "prompt_tokens"
        case .promptTokenDetails: "prompt_token_details"
        case .completionTokens: "completion_tokens"
        case .completionTokenDetails: "completion_token_details"
        case .totalCost: "total_cost"
        case .promptCost: "prompt_cost"
        case .promptCostDetails: "prompt_cost_details"
        case .completionCost: "completion_cost"
        case .completionCostDetails: "completion_cost_details"
        case .priceModelId: "price_model_id"
        case .firstTokenTime: "first_token_time"
        case .traceId: "trace_id"
        case .dottedOrder: "dotted_order"
        case .lastQueuedAt: "last_queued_at"
        case .feedbackStats: "feedback_stats"
        case .childRunIds: "child_run_ids"
        case .parentRunIds: "parent_run_ids"
        case .tags: "tags"
        case .inDataset: "in_dataset"
        case .appPath: "app_path"
        case .shareToken: "share_token"
        case .traceTier: "trace_tier"
        case .traceFirstReceivedAt: "trace_first_received_at"
        case .ttlSeconds: "ttl_seconds"
        case .traceUpgrade: "trace_upgrade"
        case .threadId: "thread_id"
        case .traceMinMaxStartTime: "trace_min_max_start_time"
        case .messages: "messages"
        case .insertedAt: "inserted_at"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction {
    public enum RunType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tool
        case chain
        case llm
        case retriever
        case embedding
        case prompt
        case parser
        case other(String)
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction {
    public enum DataSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case current
        case historical
        case lite
        case rootLite
        case runsFeedbacksRmtWide
        case other(String)
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction {
    public enum Select: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case id
        case name
        case runType
        case startTime
        case endTime
        case status
        case error
        case extra
        case events
        case inputs
        case inputsPreview
        case inputsS3Urls
        case inputsOrSignedUrl
        case outputs
        case outputsPreview
        case outputsS3Urls
        case outputsOrSignedUrl
        case s3Urls
        case errorOrSignedUrl
        case eventsOrSignedUrl
        case extraOrSignedUrl
        case serializedOrSignedUrl
        case parentRunId
        case manifestId
        case manifestS3Id
        case manifest
        case sessionId
        case serialized
        case referenceExampleId
        case referenceDatasetId
        case totalTokens
        case promptTokens
        case promptTokenDetails
        case completionTokens
        case completionTokenDetails
        case totalCost
        case promptCost
        case promptCostDetails
        case completionCost
        case completionCostDetails
        case priceModelId
        case firstTokenTime
        case traceId
        case dottedOrder
        case lastQueuedAt
        case feedbackStats
        case childRunIds
        case parentRunIds
        case tags
        case inDataset
        case appPath
        case shareToken
        case traceTier
        case traceFirstReceivedAt
        case ttlSeconds
        case traceUpgrade
        case threadId
        case traceMinMaxStartTime
        case messages
        case insertedAt
        case other(String)
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Query.RequestValues.CallAsFunction {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

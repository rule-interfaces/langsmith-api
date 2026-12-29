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
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var `public`: LangSmithContracts.API.V2.Datasets.Public { get }
            var versions: LangSmithContracts.API.V2.Datasets.Versions { get }
            func list(_ query: LangSmithContracts.API.V2.Datasets.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.DatasetsListDatasetsV2Response
            func experimentRuns(
                datasetId: String,
                _ request: LangSmithContracts.API.V2.Datasets.Request.ExperimentRuns
            ) async throws(LangSmith.Failure) -> LangSmith.DatasetsV2DatasetsExperimentRunsResponseBody
        }
    }
}

extension LangSmithContracts.API.V2.Datasets: HTTP.Interface {}

extension LangSmithContracts.API.V2.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/datasets"
        HTTP.Query.form(LangSmithContracts.API.V2.Datasets.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Datasets.ExperimentRuns: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/datasets"
        \.datasetId
        "experiment-runs"
        HTTP.Body.json(LangSmithContracts.API.V2.Datasets.Request.ExperimentRuns.self)
    }
}

extension LangSmithContracts.API.V2.Datasets {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var dataType: [LangSmithContracts.API.V2.Datasets.Request.ListQuery.DataType]?
        public var name: String?
        public var nameContains: String?
        public var metadata: String?
        public var tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var excludeCorrectionsDatasets: Bool?
        public var exclude: [String]?
        public var sortBy: LangSmithContracts.API.V2.Datasets.Request.ListQuery.SortBy?
        public var sortOrder: LangSmithContracts.API.V2.Datasets.Request.ListQuery.SortOrder?
        public var pageSize: Int64?
        public var cursor: String?

        public init(
            id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            dataType: [LangSmithContracts.API.V2.Datasets.Request.ListQuery.DataType]? = nil,
            name: String? = nil,
            nameContains: String? = nil,
            metadata: String? = nil,
            tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            excludeCorrectionsDatasets: Bool? = nil,
            exclude: [String]? = nil,
            sortBy: LangSmithContracts.API.V2.Datasets.Request.ListQuery.SortBy? = nil,
            sortOrder: LangSmithContracts.API.V2.Datasets.Request.ListQuery.SortOrder? = nil,
            pageSize: Int64? = nil,
            cursor: String? = nil
        ) {
            self.id = id
            self.dataType = dataType
            self.name = name
            self.nameContains = nameContains
            self.metadata = metadata
            self.tagValueId = tagValueId
            self.excludeCorrectionsDatasets = excludeCorrectionsDatasets
            self.exclude = exclude
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension LangSmithContracts.API.V2.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentRuns: Hashable, Sendable, JSON.Coded {
        public var comparativeExperimentId: String?
        public var cursor: String?
        public var exampleFilter: LangSmith.DatasetsExampleFilter?
        public var exampleIds: [String]?
        public var experimentIds: [String]?
        public var filters: [String: [String]]?
        public var pageSize: Int64?
        public var selects: [LangSmithContracts.API.V2.Datasets.Request.ExperimentRuns.Selects]?
        public var sort: LangSmith.DatasetsV2DatasetsExperimentRunsSort?

        public init(
            comparativeExperimentId: String? = nil,
            cursor: String? = nil,
            exampleFilter: LangSmith.DatasetsExampleFilter? = nil,
            exampleIds: [String]? = nil,
            experimentIds: [String]? = nil,
            filters: [String: [String]]? = nil,
            pageSize: Int64? = nil,
            selects: [LangSmithContracts.API.V2.Datasets.Request.ExperimentRuns.Selects]? = nil,
            sort: LangSmith.DatasetsV2DatasetsExperimentRunsSort? = nil
        ) {
            self.comparativeExperimentId = comparativeExperimentId
            self.cursor = cursor
            self.exampleFilter = exampleFilter
            self.exampleIds = exampleIds
            self.experimentIds = experimentIds
            self.filters = filters
            self.pageSize = pageSize
            self.selects = selects
            self.sort = sort
        }
    }
}

extension LangSmithContracts.API.V2.Datasets.Request.ListQuery.DataType {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Datasets.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Datasets.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Datasets.Request.ListQuery {
    public enum DataType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case kv
        case llm
        case chat
    }
}

extension LangSmithContracts.API.V2.Datasets.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case lastSessionStartTime = "last_session_start_time"
        case exampleCount = "example_count"
        case sessionCount = "session_count"
        case modifiedAt = "modified_at"
    }
}

extension LangSmithContracts.API.V2.Datasets.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension LangSmithContracts.API.V2.Datasets.Request.ExperimentRuns.Selects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ID": .id
            case "NAME": .name
            case "RUN_TYPE": .runType
            case "STATUS": .status
            case "START_TIME": .startTime
            case "END_TIME": .endTime
            case "LATENCY_SECONDS": .latencySeconds
            case "FIRST_TOKEN_TIME": .firstTokenTime
            case "ERROR": .error
            case "ERROR_PREVIEW": .errorPreview
            case "EXTRA": .extra
            case "METADATA": .metadata
            case "EVENTS": .events
            case "INPUTS": .inputs
            case "INPUTS_PREVIEW": .inputsPreview
            case "OUTPUTS": .outputs
            case "OUTPUTS_PREVIEW": .outputsPreview
            case "MANIFEST": .manifest
            case "PARENT_RUN_IDS": .parentRunIds
            case "PROJECT_ID": .projectId
            case "TRACE_ID": .traceId
            case "THREAD_ID": .threadId
            case "DOTTED_ORDER": .dottedOrder
            case "IS_ROOT": .isRoot
            case "REFERENCE_EXAMPLE_ID": .referenceExampleId
            case "REFERENCE_DATASET_ID": .referenceDatasetId
            case "TOTAL_TOKENS": .totalTokens
            case "PROMPT_TOKENS": .promptTokens
            case "COMPLETION_TOKENS": .completionTokens
            case "TOTAL_COST": .totalCost
            case "PROMPT_COST": .promptCost
            case "COMPLETION_COST": .completionCost
            case "PROMPT_TOKEN_DETAILS": .promptTokenDetails
            case "COMPLETION_TOKEN_DETAILS": .completionTokenDetails
            case "PROMPT_COST_DETAILS": .promptCostDetails
            case "COMPLETION_COST_DETAILS": .completionCostDetails
            case "PRICE_MODEL_ID": .priceModelId
            case "TAGS": .tags
            case "APP_PATH": .appPath
            case "ATTACHMENTS": .attachments
            case "THREAD_EVALUATION_TIME": .threadEvaluationTime
            case "IS_IN_DATASET": .isInDataset
            case "LAST_QUEUED_AT": .lastQueuedAt
            case "SHARE_URL": .shareUrl
            case "FEEDBACK_STATS": .feedbackStats
            case "LS_USER_ID": .lsUserId
            case "INSERTED_AT": .insertedAt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .id: "ID"
        case .name: "NAME"
        case .runType: "RUN_TYPE"
        case .status: "STATUS"
        case .startTime: "START_TIME"
        case .endTime: "END_TIME"
        case .latencySeconds: "LATENCY_SECONDS"
        case .firstTokenTime: "FIRST_TOKEN_TIME"
        case .error: "ERROR"
        case .errorPreview: "ERROR_PREVIEW"
        case .extra: "EXTRA"
        case .metadata: "METADATA"
        case .events: "EVENTS"
        case .inputs: "INPUTS"
        case .inputsPreview: "INPUTS_PREVIEW"
        case .outputs: "OUTPUTS"
        case .outputsPreview: "OUTPUTS_PREVIEW"
        case .manifest: "MANIFEST"
        case .parentRunIds: "PARENT_RUN_IDS"
        case .projectId: "PROJECT_ID"
        case .traceId: "TRACE_ID"
        case .threadId: "THREAD_ID"
        case .dottedOrder: "DOTTED_ORDER"
        case .isRoot: "IS_ROOT"
        case .referenceExampleId: "REFERENCE_EXAMPLE_ID"
        case .referenceDatasetId: "REFERENCE_DATASET_ID"
        case .totalTokens: "TOTAL_TOKENS"
        case .promptTokens: "PROMPT_TOKENS"
        case .completionTokens: "COMPLETION_TOKENS"
        case .totalCost: "TOTAL_COST"
        case .promptCost: "PROMPT_COST"
        case .completionCost: "COMPLETION_COST"
        case .promptTokenDetails: "PROMPT_TOKEN_DETAILS"
        case .completionTokenDetails: "COMPLETION_TOKEN_DETAILS"
        case .promptCostDetails: "PROMPT_COST_DETAILS"
        case .completionCostDetails: "COMPLETION_COST_DETAILS"
        case .priceModelId: "PRICE_MODEL_ID"
        case .tags: "TAGS"
        case .appPath: "APP_PATH"
        case .attachments: "ATTACHMENTS"
        case .threadEvaluationTime: "THREAD_EVALUATION_TIME"
        case .isInDataset: "IS_IN_DATASET"
        case .lastQueuedAt: "LAST_QUEUED_AT"
        case .shareUrl: "SHARE_URL"
        case .feedbackStats: "FEEDBACK_STATS"
        case .lsUserId: "LS_USER_ID"
        case .insertedAt: "INSERTED_AT"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts.API.V2.Datasets.Request.ExperimentRuns {
    public enum Selects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case id
        case name
        case runType
        case status
        case startTime
        case endTime
        case latencySeconds
        case firstTokenTime
        case error
        case errorPreview
        case extra
        case metadata
        case events
        case inputs
        case inputsPreview
        case outputs
        case outputsPreview
        case manifest
        case parentRunIds
        case projectId
        case traceId
        case threadId
        case dottedOrder
        case isRoot
        case referenceExampleId
        case referenceDatasetId
        case totalTokens
        case promptTokens
        case completionTokens
        case totalCost
        case promptCost
        case completionCost
        case promptTokenDetails
        case completionTokenDetails
        case promptCostDetails
        case completionCostDetails
        case priceModelId
        case tags
        case appPath
        case attachments
        case threadEvaluationTime
        case isInDataset
        case lastQueuedAt
        case shareUrl
        case feedbackStats
        case lsUserId
        case insertedAt
        case other(String)
    }
}

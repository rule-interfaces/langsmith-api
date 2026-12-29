public import Coder
import Form_IETF_RFC_4122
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

extension LangSmithContracts2.V1.Public.Datasets.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateQuery: GenerateQuery.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.ResponseBodyForRunsGenerateQuery
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery: HTTP.Interface {}

extension LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/public"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "datasets/runs/generate-query"
        HTTP.Body.json(LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery {
    public enum RequestValues {}
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var feedbackKeys: [LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery.RequestValues.CallAsFunction.FeedbackKeys]?

        public init(query: String, feedbackKeys: [LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery.RequestValues.CallAsFunction.FeedbackKeys]? = nil) {
            self.query = query
            self.feedbackKeys = feedbackKeys
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery.RequestValues.CallAsFunction.FeedbackKeys {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user_score": .userScore
            case "user_edited": .userEdited
            case "user_removed": .userRemoved
            case "user_opened_run": .userOpenedRun
            case "user_selected_run": .userSelectedRun
            case "results_size": .resultsSize
            case "valid_filter": .validFilter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .userScore: "user_score"
        case .userEdited: "user_edited"
        case .userRemoved: "user_removed"
        case .userOpenedRun: "user_opened_run"
        case .userSelectedRun: "user_selected_run"
        case .resultsSize: "results_size"
        case .validFilter: "valid_filter"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery.RequestValues.CallAsFunction {
    public enum FeedbackKeys: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userScore
        case userEdited
        case userRemoved
        case userOpenedRun
        case userSelectedRun
        case resultsSize
        case validFilter
        case other(String)
    }
}

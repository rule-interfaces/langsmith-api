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
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.Feedback {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Formulas: Formulas.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts2.V1.Feedback.Formulas.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.FeedbackFormula]
            func create(_ request: LangSmithContracts2.V1.Feedback.Formulas.Request.Create) async throws(LangSmith.Failure) -> LangSmith.FeedbackFormula
            func get(feedbackFormulaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.FeedbackFormula
            func replace(
                feedbackFormulaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts2.V1.Feedback.Formulas.Request.Replace
            ) async throws(LangSmith.Failure) -> LangSmith.FeedbackFormula
            func delete(feedbackFormulaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Formulas: HTTP.Interface {}

extension LangSmithContracts2.V1.Feedback.Formulas.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/feedback/formulas"
        HTTP.Query.form(LangSmithContracts2.V1.Feedback.Formulas.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Feedback.Formulas.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/feedback/formulas"
        HTTP.Body.json(LangSmithContracts2.V1.Feedback.Formulas.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Feedback.Formulas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/feedback/formulas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts2.V1.Feedback.Formulas.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/feedback/formulas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts2.V1.Feedback.Formulas.Request.Replace.self)
    }
}

extension LangSmithContracts2.V1.Feedback.Formulas.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/feedback/formulas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts2.V1.Feedback.Formulas {
    public enum Request {}
}

extension LangSmithContracts2.V1.Feedback.Formulas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var limit: Int64?
        public var offset: Int64?

        public init(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.datasetId = datasetId
            self.sessionId = sessionId
            self.limit = limit
            self.offset = offset
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Formulas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var feedbackKey: String
        public var aggregationType: LangSmithContracts2.V1.Feedback.Formulas.Request.Create.AggregationType
        public var formulaParts: [LangSmith.FeedbackFormulaWeightedVariable]
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            feedbackKey: String,
            aggregationType: LangSmithContracts2.V1.Feedback.Formulas.Request.Create.AggregationType,
            formulaParts: [LangSmith.FeedbackFormulaWeightedVariable],
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.feedbackKey = feedbackKey
            self.aggregationType = aggregationType
            self.formulaParts = formulaParts
            self.datasetId = datasetId
            self.sessionId = sessionId
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Formulas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var feedbackKey: String
        public var aggregationType: LangSmithContracts2.V1.Feedback.Formulas.Request.Replace.AggregationType
        public var formulaParts: [LangSmith.FeedbackFormulaWeightedVariable]

        public init(feedbackKey: String, aggregationType: LangSmithContracts2.V1.Feedback.Formulas.Request.Replace.AggregationType, formulaParts: [LangSmith.FeedbackFormulaWeightedVariable]) {
            self.feedbackKey = feedbackKey
            self.aggregationType = aggregationType
            self.formulaParts = formulaParts
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Formulas.Request.Create.AggregationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sum": .sum
            case "avg": .avg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sum: "sum"
        case .avg: "avg"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Formulas.Request.Create {
    public enum AggregationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sum
        case avg
        case other(String)
    }
}

extension LangSmithContracts2.V1.Feedback.Formulas.Request.Replace.AggregationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sum": .sum
            case "avg": .avg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sum: "sum"
        case .avg: "avg"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Formulas.Request.Replace {
    public enum AggregationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sum
        case avg
        case other(String)
    }
}

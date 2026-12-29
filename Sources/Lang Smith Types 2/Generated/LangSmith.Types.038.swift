public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackFormula: Hashable, Sendable, JSON.Coded {
        public var feedbackKey: String
        public var aggregationType: LangSmith.FeedbackFormula.AggregationType
        public var formulaParts: [LangSmith.FeedbackFormulaWeightedVariable]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            feedbackKey: String,
            aggregationType: LangSmith.FeedbackFormula.AggregationType,
            formulaParts: [LangSmith.FeedbackFormulaWeightedVariable],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.feedbackKey = feedbackKey
            self.aggregationType = aggregationType
            self.formulaParts = formulaParts
            self.id = id
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.datasetId = datasetId
            self.sessionId = sessionId
        }
    }
}

extension LangSmith.FeedbackFormula.AggregationType {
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

extension LangSmith.FeedbackFormula {
    public enum AggregationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sum
        case avg
        case other(String)
    }
}

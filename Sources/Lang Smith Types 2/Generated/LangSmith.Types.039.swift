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
    public struct Feedback: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var score: LangSmith.Feedback.Score?
        public var value: LangSmith.Feedback.Value?
        public var comment: String?
        public var correction: LangSmith.Feedback.Correction?
        public var feedbackGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isRoot: Bool?
        public var feedbackSource: LangSmith.FeedbackSource?
        public var extra: JSON?
        public var feedbackThreadId: String?

        public init(
            key: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            score: LangSmith.Feedback.Score? = nil,
            value: LangSmith.Feedback.Value? = nil,
            comment: String? = nil,
            correction: LangSmith.Feedback.Correction? = nil,
            feedbackGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isRoot: Bool? = nil,
            feedbackSource: LangSmith.FeedbackSource? = nil,
            extra: JSON? = nil,
            feedbackThreadId: String? = nil
        ) {
            self.key = key
            self.id = id
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.score = score
            self.value = value
            self.comment = comment
            self.correction = correction
            self.feedbackGroupId = feedbackGroupId
            self.comparativeExperimentId = comparativeExperimentId
            self.runId = runId
            self.sessionId = sessionId
            self.traceId = traceId
            self.startTime = startTime
            self.isRoot = isRoot
            self.feedbackSource = feedbackSource
            self.extra = extra
            self.feedbackThreadId = feedbackThreadId
        }
    }
}

extension LangSmith.Feedback.Score {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.Feedback.Value {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.Feedback.Correction {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.Feedback {
    public enum Score: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension LangSmith.Feedback {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        indirect case flag(Bool)
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension LangSmith.Feedback {
    public enum Correction: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(String)
        case other(JSON)
    }
}

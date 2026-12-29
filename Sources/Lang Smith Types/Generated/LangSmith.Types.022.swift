public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackCreateCore: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var score: LangSmith.FeedbackCreateCore.Score?
        public var value: LangSmith.FeedbackCreateCore.Value?
        public var comment: String?
        public var correction: LangSmith.FeedbackCreateCore.Correction?
        public var feedbackGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var feedbackSource: LangSmith.FeedbackCreateCore.FeedbackSource?
        public var feedbackConfig: LangSmith.FeedbackConfig?
        public var extra: JSON?

        public init(
            key: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            score: LangSmith.FeedbackCreateCore.Score? = nil,
            value: LangSmith.FeedbackCreateCore.Value? = nil,
            comment: String? = nil,
            correction: LangSmith.FeedbackCreateCore.Correction? = nil,
            feedbackGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            feedbackSource: LangSmith.FeedbackCreateCore.FeedbackSource? = nil,
            feedbackConfig: LangSmith.FeedbackConfig? = nil,
            extra: JSON? = nil
        ) {
            self.key = key
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.score = score
            self.value = value
            self.comment = comment
            self.correction = correction
            self.feedbackGroupId = feedbackGroupId
            self.comparativeExperimentId = comparativeExperimentId
            self.id = id
            self.feedbackSource = feedbackSource
            self.feedbackConfig = feedbackConfig
            self.extra = extra
        }
    }
}

extension LangSmith.FeedbackCreateCore.Score {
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

extension LangSmith.FeedbackCreateCore.Value {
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

extension LangSmith.FeedbackCreateCore.Correction {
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

extension LangSmith.FeedbackCreateCore.FeedbackSource {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("app") { return .appFeedbackSource(try LangSmith.AppFeedbackSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("api") { return .apiFeedbackSource(try LangSmith.APIFeedbackSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("model") { return .modelFeedbackSource(try LangSmith.ModelFeedbackSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("auto_eval") { return .autoEvalFeedbackSource(try LangSmith.AutoEvalFeedbackSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appFeedbackSource(let value): try LangSmith.AppFeedbackSource.coder.json(value)
                case .apiFeedbackSource(let value): try LangSmith.APIFeedbackSource.coder.json(value)
                case .modelFeedbackSource(let value): try LangSmith.ModelFeedbackSource.coder.json(value)
                case .autoEvalFeedbackSource(let value): try LangSmith.AutoEvalFeedbackSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.FeedbackCreateCore {
    public enum Score: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension LangSmith.FeedbackCreateCore {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        indirect case flag(Bool)
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension LangSmith.FeedbackCreateCore {
    public enum Correction: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmith.FeedbackCreateCore {
    public enum FeedbackSource: Hashable, Sendable, JSON.Coded {
        indirect case appFeedbackSource(LangSmith.AppFeedbackSource)
        indirect case apiFeedbackSource(LangSmith.APIFeedbackSource)
        indirect case modelFeedbackSource(LangSmith.ModelFeedbackSource)
        indirect case autoEvalFeedbackSource(LangSmith.AutoEvalFeedbackSource)
        case other(JSON)
    }
}

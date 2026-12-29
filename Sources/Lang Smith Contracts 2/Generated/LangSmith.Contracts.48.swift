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
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feedback: Feedback.Interface, Sendable {
        public protocol Interface {
            var formulas: LangSmithContracts2.V1.Feedback.Formulas { get }
            var tokens: LangSmithContracts2.V1.Feedback.Tokens { get }
            func get(feedbackId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts2.V1.Feedback.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.Feedback
            func update(feedbackId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts2.V1.Feedback.Request.Update) async throws(LangSmith.Failure) -> LangSmith.Feedback
            func delete(feedbackId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
            func list(_ query: LangSmithContracts2.V1.Feedback.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.Feedback]
            func create(_ request: LangSmithContracts2.V1.Feedback.Request.Create) async throws(LangSmith.Failure) -> LangSmith.Feedback
        }
    }
}

extension LangSmithContracts2.V1.Feedback: HTTP.Interface {}

extension LangSmithContracts2.V1.Feedback.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/feedback/formulas", "api/v1/feedback/tokens")
        "api/v1/feedback"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts2.V1.Feedback.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.Feedback.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/feedback"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts2.V1.Feedback.Request.Update.self)
    }
}

extension LangSmithContracts2.V1.Feedback.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/feedback"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts2.V1.Feedback.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/feedback"
        HTTP.Query.form(LangSmithContracts2.V1.Feedback.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Feedback.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/feedback"
        HTTP.Body.json(LangSmithContracts2.V1.Feedback.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Feedback {
    public enum Request {}
}

extension LangSmithContracts2.V1.Feedback.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeUserNames: Bool?

        public init(includeUserNames: Bool? = nil) {
            self.includeUserNames = includeUserNames
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var score: LangSmithContracts2.V1.Feedback.Request.Update.Score?
        public var value: LangSmithContracts2.V1.Feedback.Request.Update.Value?
        public var comment: String?
        public var correction: LangSmithContracts2.V1.Feedback.Request.Update.Correction?
        public var feedbackConfig: LangSmith.FeedbackConfig?

        public init(
            score: LangSmithContracts2.V1.Feedback.Request.Update.Score? = nil,
            value: LangSmithContracts2.V1.Feedback.Request.Update.Value? = nil,
            comment: String? = nil,
            correction: LangSmithContracts2.V1.Feedback.Request.Update.Correction? = nil,
            feedbackConfig: LangSmith.FeedbackConfig? = nil
        ) {
            self.score = score
            self.value = value
            self.comment = comment
            self.correction = correction
            self.feedbackConfig = feedbackConfig
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var run: LangSmithContracts2.V1.Feedback.Request.ListQuery.Run?
        public var key: [String]?
        public var session: LangSmithContracts2.V1.Feedback.Request.ListQuery.Session?
        public var source: [LangSmithContracts2.V1.Feedback.Request.ListQuery.Source]?
        public var limit: Int64?
        public var offset: Int64?
        public var user: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var hasComment: Bool?
        public var hasScore: Bool?
        public var level: LangSmithContracts2.V1.Feedback.Request.ListQuery.Level?
        public var maxCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var feedbackThreadId: String?
        public var includeUserNames: Bool?
        public var comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            run: LangSmithContracts2.V1.Feedback.Request.ListQuery.Run? = nil,
            key: [String]? = nil,
            session: LangSmithContracts2.V1.Feedback.Request.ListQuery.Session? = nil,
            source: [LangSmithContracts2.V1.Feedback.Request.ListQuery.Source]? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            user: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            hasComment: Bool? = nil,
            hasScore: Bool? = nil,
            level: LangSmithContracts2.V1.Feedback.Request.ListQuery.Level? = nil,
            maxCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            feedbackThreadId: String? = nil,
            includeUserNames: Bool? = nil,
            comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.run = run
            self.key = key
            self.session = session
            self.source = source
            self.limit = limit
            self.offset = offset
            self.user = user
            self.hasComment = hasComment
            self.hasScore = hasScore
            self.level = level
            self.maxCreatedAt = maxCreatedAt
            self.minCreatedAt = minCreatedAt
            self.feedbackThreadId = feedbackThreadId
            self.includeUserNames = includeUserNames
            self.comparativeExperimentId = comparativeExperimentId
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var score: LangSmithContracts2.V1.Feedback.Request.Create.Score?
        public var value: LangSmithContracts2.V1.Feedback.Request.Create.Value?
        public var comment: String?
        public var correction: LangSmithContracts2.V1.Feedback.Request.Create.Correction?
        public var feedbackGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var address: String?
        public var traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var feedbackThreadId: String?
        public var extendTraceRetention: Bool?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var feedbackSource: LangSmithContracts2.V1.Feedback.Request.Create.FeedbackSource?
        public var feedbackConfig: LangSmith.FeedbackConfig?
        public var feedbackConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var error: Bool?
        public var extra: JSON?

        public init(
            key: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            score: LangSmithContracts2.V1.Feedback.Request.Create.Score? = nil,
            value: LangSmithContracts2.V1.Feedback.Request.Create.Value? = nil,
            comment: String? = nil,
            correction: LangSmithContracts2.V1.Feedback.Request.Create.Correction? = nil,
            feedbackGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            address: String? = nil,
            traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            feedbackThreadId: String? = nil,
            extendTraceRetention: Bool? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            feedbackSource: LangSmithContracts2.V1.Feedback.Request.Create.FeedbackSource? = nil,
            feedbackConfig: LangSmith.FeedbackConfig? = nil,
            feedbackConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            error: Bool? = nil,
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
            self.runId = runId
            self.sessionId = sessionId
            self.address = address
            self.traceId = traceId
            self.startTime = startTime
            self.feedbackThreadId = feedbackThreadId
            self.extendTraceRetention = extendTraceRetention
            self.id = id
            self.feedbackSource = feedbackSource
            self.feedbackConfig = feedbackConfig
            self.feedbackConfigId = feedbackConfigId
            self.error = error
            self.extra = extra
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Request.Update.Score {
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

extension LangSmithContracts2.V1.Feedback.Request.Update.Value {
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

extension LangSmithContracts2.V1.Feedback.Request.Update.Correction {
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

extension LangSmithContracts2.V1.Feedback.Request.Update {
    public enum Score: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension LangSmithContracts2.V1.Feedback.Request.Update {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        indirect case flag(Bool)
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension LangSmithContracts2.V1.Feedback.Request.Update {
    public enum Correction: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmithContracts2.V1.Feedback.Request.ListQuery.Run {
    public static var fields: LangSmith.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = LangSmith.read(Form.Repeated(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields), node) { return .list(value) }
                if let value = LangSmith.read(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields).serialize(value, into: &node)
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Feedback.Request.ListQuery.Session {
    public static var fields: LangSmith.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = LangSmith.read(Form.Repeated(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields), node) { return .list(value) }
                if let value = LangSmith.read(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields).serialize(value, into: &node)
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Feedback.Request.ListQuery.Source {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Feedback.Request.ListQuery.Level {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Feedback.Request.ListQuery {
    public indirect enum Run: Hashable, Sendable, Form.Coded {
        case list([Coder::Coder.Text<IETF.RFC.`9562`.UUID>])
        case text(Coder::Coder.Text<IETF.RFC.`9562`.UUID>)
    }
}

extension LangSmithContracts2.V1.Feedback.Request.ListQuery {
    public indirect enum Session: Hashable, Sendable, Form.Coded {
        case list([Coder::Coder.Text<IETF.RFC.`9562`.UUID>])
        case text(Coder::Coder.Text<IETF.RFC.`9562`.UUID>)
    }
}

extension LangSmithContracts2.V1.Feedback.Request.ListQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case api
        case model
        case app
        case autoEval = "auto_eval"
    }
}

extension LangSmithContracts2.V1.Feedback.Request.ListQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case run
        case session
    }
}

extension LangSmithContracts2.V1.Feedback.Request.Create.Score {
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

extension LangSmithContracts2.V1.Feedback.Request.Create.Value {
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

extension LangSmithContracts2.V1.Feedback.Request.Create.Correction {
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

extension LangSmithContracts2.V1.Feedback.Request.Create.FeedbackSource {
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

extension LangSmithContracts2.V1.Feedback.Request.Create {
    public enum Score: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension LangSmithContracts2.V1.Feedback.Request.Create {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        indirect case flag(Bool)
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension LangSmithContracts2.V1.Feedback.Request.Create {
    public enum Correction: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmithContracts2.V1.Feedback.Request.Create {
    public enum FeedbackSource: Hashable, Sendable, JSON.Coded {
        indirect case appFeedbackSource(LangSmith.AppFeedbackSource)
        indirect case apiFeedbackSource(LangSmith.APIFeedbackSource)
        indirect case modelFeedbackSource(LangSmith.ModelFeedbackSource)
        indirect case autoEvalFeedbackSource(LangSmith.AutoEvalFeedbackSource)
        case other(JSON)
    }
}

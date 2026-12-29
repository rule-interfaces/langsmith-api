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

extension LangSmithContracts2.V1.Feedback {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts2.V1.Feedback.Tokens.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.FeedbackIngestToken]
            func create(_ request: LangSmithContracts2.V1.Feedback.Tokens.Request.CreateRequestBody) async throws(LangSmith.Failure) -> LangSmithContracts2.V1.Feedback.Tokens.Reply.CreateRequest
            func get(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts2.V1.Feedback.Tokens.Request.GetQuery) async throws(LangSmith.Failure) -> JSON
            func create(token: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens: HTTP.Interface {}

extension LangSmithContracts2.V1.Feedback.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/feedback/tokens"
        HTTP.Query.form(LangSmithContracts2.V1.Feedback.Tokens.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.CreateRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/feedback/tokens"
        HTTP.Body.json(LangSmithContracts2.V1.Feedback.Tokens.Request.CreateRequestBody.self)
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/feedback/tokens"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts2.V1.Feedback.Tokens.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.CreateToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/feedback/tokens"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken.self)
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens {
    public enum Request {}
}

extension LangSmithContracts2.V1.Feedback.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.runId = runId
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Request {
    public enum CreateRequestBody: Hashable, Sendable, JSON.Coded {
        indirect case feedbackIngestTokenCreate(LangSmith.FeedbackIngestTokenCreate)
        indirect case list([LangSmith.FeedbackIngestTokenCreate])
        case other(JSON)
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var score: LangSmithContracts2.V1.Feedback.Tokens.Request.GetQuery.Score?
        public var extendTraceRetention: Bool?
        public var value: LangSmithContracts2.V1.Feedback.Tokens.Request.GetQuery.Value?
        public var comment: String?
        public var correction: String?

        public init(
            score: LangSmithContracts2.V1.Feedback.Tokens.Request.GetQuery.Score? = nil,
            extendTraceRetention: Bool? = nil,
            value: LangSmithContracts2.V1.Feedback.Tokens.Request.GetQuery.Value? = nil,
            comment: String? = nil,
            correction: String? = nil
        ) {
            self.score = score
            self.extendTraceRetention = extendTraceRetention
            self.value = value
            self.comment = comment
            self.correction = correction
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateToken: Hashable, Sendable, JSON.Coded {
        public var score: LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken.Score?
        public var extendTraceRetention: Bool?
        public var value: LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken.Value?
        public var comment: String?
        public var correction: LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken.Correction?
        public var metadata: JSON?

        public init(
            score: LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken.Score? = nil,
            extendTraceRetention: Bool? = nil,
            value: LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken.Value? = nil,
            comment: String? = nil,
            correction: LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken.Correction? = nil,
            metadata: JSON? = nil
        ) {
            self.score = score
            self.extendTraceRetention = extendTraceRetention
            self.value = value
            self.comment = comment
            self.correction = correction
            self.metadata = metadata
        }
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens {
    public enum Reply {}
}

extension LangSmithContracts2.V1.Feedback.Tokens.Reply {
    public enum CreateRequest: Hashable, Sendable, JSON.Coded {
        indirect case feedbackIngestToken(LangSmith.FeedbackIngestToken)
        indirect case list([LangSmith.FeedbackIngestToken])
        case other(JSON)
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Request.CreateRequestBody {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && LangSmith.has(json, ["run_id", "feedback_key"]) { return .feedbackIngestTokenCreate(try LangSmith.FeedbackIngestTokenCreate.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(LangSmith.FeedbackIngestTokenCreate.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .feedbackIngestTokenCreate(let value): try LangSmith.FeedbackIngestTokenCreate.coder.json(value)
                case .list(let value): try JSON.Array(LangSmith.FeedbackIngestTokenCreate.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Reply.CreateRequest {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && LangSmith.has(json, ["id", "url", "expires_at", "feedback_key"]) { return .feedbackIngestToken(try LangSmith.FeedbackIngestToken.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(LangSmith.FeedbackIngestToken.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .feedbackIngestToken(let value): try LangSmith.FeedbackIngestToken.coder.json(value)
                case .list(let value): try JSON.Array(LangSmith.FeedbackIngestToken.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Request.GetQuery.Score {
    public static var fields: LangSmith.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = LangSmith.read(Int64.fields, node) { return .integer(value) }
                if let value = LangSmith.read(Bool.fields, node) { return .flag(value) }
                if let value = LangSmith.read(Double.fields, node) { return .number(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Request.GetQuery.Value {
    public static var fields: LangSmith.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = LangSmith.read(Int64.fields, node) { return .integer(value) }
                if let value = LangSmith.read(Bool.fields, node) { return .flag(value) }
                if let value = LangSmith.read(Double.fields, node) { return .number(value) }
                if let value = LangSmith.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 4 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Request.GetQuery {
    public indirect enum Score: Hashable, Sendable, Form.Coded {
        case number(Double)
        case integer(Int64)
        case flag(Bool)
        case other(String)
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Request.GetQuery {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case number(Double)
        case integer(Int64)
        case flag(Bool)
        case text(String)
        case other(String)
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken.Score {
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

extension LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken.Value {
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
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken.Correction {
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

extension LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken {
    public enum Score: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmithContracts2.V1.Feedback.Tokens.Request.CreateToken {
    public enum Correction: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(String)
        case other(JSON)
    }
}

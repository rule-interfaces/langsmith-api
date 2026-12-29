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

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelPriceMap: ModelPriceMap.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts3.V1.ModelPriceMap.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.ModelPriceMap]
            func create(
                _ request: LangSmithContracts3.V1.ModelPriceMap.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts3.V1.ModelPriceMap.Reply.CreateHeaders, LangSmith.ModelPriceMap>
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.ModelPriceMap
            func replace(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts3.V1.ModelPriceMap.Request.Replace) async throws(LangSmith.Failure) -> LangSmith.ModelPriceMap
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, JSON?>
        }
    }
}

extension LangSmithContracts3.V1.ModelPriceMap: HTTP.Interface {}

extension LangSmithContracts3.V1.ModelPriceMap.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/model-price-map"
        HTTP.Query.form(LangSmithContracts3.V1.ModelPriceMap.Request.ListQuery.self)
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/model-price-map"
        HTTP.Body.json(LangSmithContracts3.V1.ModelPriceMap.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts3.V1.ModelPriceMap.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.ModelPriceMap.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts3.V1.ModelPriceMap.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.ModelPriceMap.coder)), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/model-price-map"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/model-price-map"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts3.V1.ModelPriceMap.Request.Replace.self)
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/model-price-map"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<JSON.Codec>>>, LangSmith.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(JSON.coder))), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts3.V1.ModelPriceMap {
    public enum Request {}
}

extension LangSmithContracts3.V1.ModelPriceMap.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var q: String?
        public var provider: [String]?
        public var sortBy: String?
        public var sortOrder: LangSmithContracts3.V1.ModelPriceMap.Request.ListQuery.SortOrder?
        public var modelConfigId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            offset: Int64? = nil,
            limit: Int64? = nil,
            q: String? = nil,
            provider: [String]? = nil,
            sortBy: String? = nil,
            sortOrder: LangSmithContracts3.V1.ModelPriceMap.Request.ListQuery.SortOrder? = nil,
            modelConfigId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.offset = offset
            self.limit = limit
            self.q = q
            self.provider = provider
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.modelConfigId = modelConfigId
        }
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var promptCost: LangSmithContracts3.V1.ModelPriceMap.Request.Create.PromptCost
        public var completionCost: LangSmithContracts3.V1.ModelPriceMap.Request.Create.CompletionCost
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var matchPath: [String]?
        public var matchPattern: String?
        public var modelConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var promptCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Create.PromptCostDetails]?
        public var completionCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Create.CompletionCostDetails]?
        public var provider: String?
        public var promptTokensAbove: Int64?

        public init(
            name: String,
            promptCost: LangSmithContracts3.V1.ModelPriceMap.Request.Create.PromptCost,
            completionCost: LangSmithContracts3.V1.ModelPriceMap.Request.Create.CompletionCost,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            matchPath: [String]? = nil,
            matchPattern: String? = nil,
            modelConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            promptCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Create.PromptCostDetails]? = nil,
            completionCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Create.CompletionCostDetails]? = nil,
            provider: String? = nil,
            promptTokensAbove: Int64? = nil
        ) {
            self.name = name
            self.promptCost = promptCost
            self.completionCost = completionCost
            self.startTime = startTime
            self.matchPath = matchPath
            self.matchPattern = matchPattern
            self.modelConfigId = modelConfigId
            self.promptCostDetails = promptCostDetails
            self.completionCostDetails = completionCostDetails
            self.provider = provider
            self.promptTokensAbove = promptTokensAbove
        }
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var promptCost: LangSmithContracts3.V1.ModelPriceMap.Request.Replace.PromptCost
        public var completionCost: LangSmithContracts3.V1.ModelPriceMap.Request.Replace.CompletionCost
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var matchPath: [String]?
        public var matchPattern: String?
        public var modelConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var promptCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Replace.PromptCostDetails]?
        public var completionCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Replace.CompletionCostDetails]?
        public var provider: String?
        public var promptTokensAbove: Int64?

        public init(
            name: String,
            promptCost: LangSmithContracts3.V1.ModelPriceMap.Request.Replace.PromptCost,
            completionCost: LangSmithContracts3.V1.ModelPriceMap.Request.Replace.CompletionCost,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            matchPath: [String]? = nil,
            matchPattern: String? = nil,
            modelConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            promptCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Replace.PromptCostDetails]? = nil,
            completionCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Replace.CompletionCostDetails]? = nil,
            provider: String? = nil,
            promptTokensAbove: Int64? = nil
        ) {
            self.name = name
            self.promptCost = promptCost
            self.completionCost = completionCost
            self.startTime = startTime
            self.matchPath = matchPath
            self.matchPattern = matchPattern
            self.modelConfigId = modelConfigId
            self.promptCostDetails = promptCostDetails
            self.completionCostDetails = completionCostDetails
            self.provider = provider
            self.promptTokensAbove = promptTokensAbove
        }
    }
}

extension LangSmithContracts3.V1.ModelPriceMap {
    public enum Reply {}
}

extension LangSmithContracts3.V1.ModelPriceMap.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Create.PromptCost {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Create.CompletionCost {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Create.PromptCostDetails {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Create.CompletionCostDetails {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Create {
    public enum PromptCost: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Create {
    public enum CompletionCost: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Create {
    public enum PromptCostDetails: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Create {
    public enum CompletionCostDetails: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts3.V1.ModelPriceMap.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Replace.PromptCost {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Replace.CompletionCost {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Replace.PromptCostDetails {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Replace.CompletionCostDetails {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Replace {
    public enum PromptCost: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Replace {
    public enum CompletionCost: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Replace {
    public enum PromptCostDetails: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.ModelPriceMap.Request.Replace {
    public enum CompletionCostDetails: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

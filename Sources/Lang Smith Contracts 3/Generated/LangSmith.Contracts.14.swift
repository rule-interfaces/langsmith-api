public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts3.V1.Charts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: LangSmithContracts3.V1.Charts.Create.Request.CreateQuery,
                _ request: LangSmithContracts3.V1.Charts.Create.Request.CreateBody
            ) async throws(LangSmith.Failure) -> LangSmithContracts3.V1.Charts.Create.Reply.Create
        }
    }
}

extension LangSmithContracts3.V1.Charts.Create: HTTP.Interface {}

extension LangSmithContracts3.V1.Charts.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/charts/create"
        HTTP.Query.form(LangSmithContracts3.V1.Charts.Create.Request.CreateQuery.self)
        HTTP.Body.json(LangSmithContracts3.V1.Charts.Create.Request.CreateBody.self)
    }
}

extension LangSmithContracts3.V1.Charts.Create {
    public enum Request {}
}

extension LangSmithContracts3.V1.Charts.Create.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var accessScope: LangSmithContracts3.V1.Charts.Create.Request.CreateQuery.AccessScope?

        public init(accessScope: LangSmithContracts3.V1.Charts.Create.Request.CreateQuery.AccessScope? = nil) {
            self.accessScope = accessScope
        }
    }
}

extension LangSmithContracts3.V1.Charts.Create.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case customChartCreate(LangSmith.CustomChartCreate)
        indirect case customTextBlockCreate(LangSmith.CustomTextBlockCreate)
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.Charts.Create {
    public enum Reply {}
}

extension LangSmithContracts3.V1.Charts.Create.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case customChartResponse(LangSmith.CustomChartResponse)
        indirect case customTextBlockResponse(LangSmith.CustomTextBlockResponse)
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.Charts.Create.Request.CreateQuery.AccessScope {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Charts.Create.Request.CreateQuery {
    public enum AccessScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case organization
        case workspace
    }
}

extension LangSmithContracts3.V1.Charts.Create.Request.CreateBody {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["chart_type"] == .string("text") { return .customTextBlockCreate(try LangSmith.CustomTextBlockCreate.coder.parse(json: json)) }
                if json.isObject
                    && (json["chart_type"] == .string("line")
                        || json["chart_type"] == .string("bar")
                        || json["chart_type"] == .string("table")
                        || json["chart_type"] == .string("kpi")
                        || json["chart_type"] == .string("top-k")
                        || json["chart_type"] == .string("pie"))
                {
                    return .customChartCreate(try LangSmith.CustomChartCreate.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customChartCreate(let value): try LangSmith.CustomChartCreate.coder.json(value)
                case .customTextBlockCreate(let value): try LangSmith.CustomTextBlockCreate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.Charts.Create.Reply.Create {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["chart_type"] == .string("text") { return .customTextBlockResponse(try LangSmith.CustomTextBlockResponse.coder.parse(json: json)) }
                if json.isObject
                    && (json["chart_type"] == .string("line")
                        || json["chart_type"] == .string("bar")
                        || json["chart_type"] == .string("table")
                        || json["chart_type"] == .string("kpi")
                        || json["chart_type"] == .string("top-k")
                        || json["chart_type"] == .string("pie"))
                {
                    return .customChartResponse(try LangSmith.CustomChartResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customChartResponse(let value): try LangSmith.CustomChartResponse.coder.json(value)
                case .customTextBlockResponse(let value): try LangSmith.CustomTextBlockResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

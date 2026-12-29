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

extension LangSmithContracts1.V1.Sessions.Insights.Configs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Generate: Generate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Sessions.Insights.Configs.Generate.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.GenerateClusteringJobConfigResponse
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Configs.Generate: HTTP.Interface {}

extension LangSmithContracts1.V1.Sessions.Insights.Configs.Generate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "insights/configs/generate"
        HTTP.Body.json(LangSmithContracts1.V1.Sessions.Insights.Configs.Generate.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Configs.Generate {
    public enum RequestValues {}
}

extension LangSmithContracts1.V1.Sessions.Insights.Configs.Generate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var userContext: [String: String]
        public var model: LangSmithContracts1.V1.Sessions.Insights.Configs.Generate.RequestValues.CallAsFunction.Model?
        public var clusterModel: String?
        public var summaryModel: String?

        public init(
            userContext: [String: String],
            model: LangSmithContracts1.V1.Sessions.Insights.Configs.Generate.RequestValues.CallAsFunction.Model? = nil,
            clusterModel: String? = nil,
            summaryModel: String? = nil
        ) {
            self.userContext = userContext
            self.model = model
            self.clusterModel = clusterModel
            self.summaryModel = summaryModel
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Configs.Generate.RequestValues.CallAsFunction.Model {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openai": .openai
            case "anthropic": .anthropic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openai: "openai"
        case .anthropic: "anthropic"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Configs.Generate.RequestValues.CallAsFunction {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openai
        case anthropic
        case other(String)
    }
}

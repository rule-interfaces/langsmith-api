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

extension LangSmithContracts1.V1.Sessions.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configs: Configs.Interface, Sendable {
        public protocol Interface {
            var generate: LangSmithContracts1.V1.Sessions.Insights.Configs.Generate { get }
            func get(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts1.V1.Sessions.Insights.Configs.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.GetClusteringJobConfigsResponse
            func create(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Sessions.Insights.Configs.Request.Create
            ) async throws(LangSmith.Failure) -> LangSmith.CreateClusteringJobConfigResponse
            func update(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                configId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Sessions.Insights.Configs.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.CreateClusteringJobConfigResponse
            func delete(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                configId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(LangSmith.Failure) -> LangSmith.DeleteClusteringJobConfigResponse
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Configs: HTTP.Interface {}

extension LangSmithContracts1.V1.Sessions.Insights.Configs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "insights/configs"
        HTTP.Query.form(LangSmithContracts1.V1.Sessions.Insights.Configs.Request.GetQuery.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Configs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "insights/configs"
        HTTP.Body.json(LangSmithContracts1.V1.Sessions.Insights.Configs.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Configs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "insights/configs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts1.V1.Sessions.Insights.Configs.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Configs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "insights/configs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Configs {
    public enum Request {}
}

extension LangSmithContracts1.V1.Sessions.Insights.Configs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includePrebuilts: Bool?

        public init(includePrebuilts: Bool? = nil) {
            self.includePrebuilts = includePrebuilts
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Configs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var config: LangSmith.CreateRunClusteringJobRequest
        public var description: String?
        public var scheduleCron: String?

        public init(name: String, config: LangSmith.CreateRunClusteringJobRequest, description: String? = nil, scheduleCron: String? = nil) {
            self.name = name
            self.config = config
            self.description = description
            self.scheduleCron = scheduleCron
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Configs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var config: LangSmith.CreateRunClusteringJobRequest?
        public var scheduleCron: String?

        public init(name: String? = nil, description: String? = nil, config: LangSmith.CreateRunClusteringJobRequest? = nil, scheduleCron: String? = nil) {
            self.name = name
            self.description = description
            self.config = config
            self.scheduleCron = scheduleCron
        }
    }
}

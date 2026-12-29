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

extension LangSmithContracts1.V1.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            var configs: LangSmithContracts1.V1.Sessions.Insights.Configs { get }
            var clusters: LangSmithContracts1.V1.Sessions.Insights.Clusters { get }
            var runs: LangSmithContracts1.V1.Sessions.Insights.Runs { get }
            func get(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts1.V1.Sessions.Insights.Request.GetSessionIdQuery
            ) async throws(LangSmith.Failure) -> LangSmith.GetRunClusteringJobsResponse
            func create(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Sessions.Insights.Request.Create
            ) async throws(LangSmith.Failure) -> LangSmith.CreateRunClusteringJobResponse
            func get(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.GetRunClusteringJobResponse
            func update(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Sessions.Insights.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.UpdateRunClusteringJobResponse
            func delete(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.DeleteRunClusteringJobResponse
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Insights: HTTP.Interface {}

extension LangSmithContracts1.V1.Sessions.Insights.GetSessionIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "insights"
        HTTP.Query.form(LangSmithContracts1.V1.Sessions.Insights.Request.GetSessionIdQuery.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "insights"
        HTTP.Body.json(LangSmithContracts1.V1.Sessions.Insights.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.GetSessionIdJobId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/sessions/{}/insights/configs")
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "insights"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "insights"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts1.V1.Sessions.Insights.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "insights"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Insights {
    public enum Request {}
}

extension LangSmithContracts1.V1.Sessions.Insights.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSessionIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var configId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var legacy: Bool?

        public init(limit: Int64? = nil, offset: Int64? = nil, configId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, legacy: Bool? = nil) {
            self.limit = limit
            self.offset = offset
            self.configId = configId
            self.legacy = legacy
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var configId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastNHours: Int64?
        public var hierarchy: [Int64]?
        public var partitions: [String: String]?
        public var sample: LangSmithContracts1.V1.Sessions.Insights.Request.Create.Sample?
        public var summaryPrompt: String?
        public var filter: String?
        public var name: String?
        public var attributeSchemas: JSON?
        public var userContext: [String: String]?
        public var model: LangSmithContracts1.V1.Sessions.Insights.Request.Create.Model?
        public var clusterModel: String?
        public var summaryModel: String?
        public var isScheduled: Bool?
        public var validateModelSecrets: Bool?

        public init(
            configId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastNHours: Int64? = nil,
            hierarchy: [Int64]? = nil,
            partitions: [String: String]? = nil,
            sample: LangSmithContracts1.V1.Sessions.Insights.Request.Create.Sample? = nil,
            summaryPrompt: String? = nil,
            filter: String? = nil,
            name: String? = nil,
            attributeSchemas: JSON? = nil,
            userContext: [String: String]? = nil,
            model: LangSmithContracts1.V1.Sessions.Insights.Request.Create.Model? = nil,
            clusterModel: String? = nil,
            summaryModel: String? = nil,
            isScheduled: Bool? = nil,
            validateModelSecrets: Bool? = nil
        ) {
            self.configId = configId
            self.startTime = startTime
            self.endTime = endTime
            self.lastNHours = lastNHours
            self.hierarchy = hierarchy
            self.partitions = partitions
            self.sample = sample
            self.summaryPrompt = summaryPrompt
            self.filter = filter
            self.name = name
            self.attributeSchemas = attributeSchemas
            self.userContext = userContext
            self.model = model
            self.clusterModel = clusterModel
            self.summaryModel = summaryModel
            self.isScheduled = isScheduled
            self.validateModelSecrets = validateModelSecrets
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Request.Create.Sample {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Request.Create.Model {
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

extension LangSmithContracts1.V1.Sessions.Insights.Request.Create {
    public enum Sample: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openai
        case anthropic
        case other(String)
    }
}

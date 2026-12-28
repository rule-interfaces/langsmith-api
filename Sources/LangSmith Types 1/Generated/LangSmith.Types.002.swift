public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRunClusteringJobRequest: Hashable, Sendable, JSON.Coded {
        public var configId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastNHours: Int64?
        public var hierarchy: [Int64]?
        public var partitions: [String: String]?
        public var sample: LangSmith.CreateRunClusteringJobRequest.Sample?
        public var summaryPrompt: String?
        public var filter: String?
        public var name: String?
        public var attributeSchemas: JSON?
        public var userContext: [String: String]?
        public var model: LangSmith.CreateRunClusteringJobRequest.Model?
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
            sample: LangSmith.CreateRunClusteringJobRequest.Sample? = nil,
            summaryPrompt: String? = nil,
            filter: String? = nil,
            name: String? = nil,
            attributeSchemas: JSON? = nil,
            userContext: [String: String]? = nil,
            model: LangSmith.CreateRunClusteringJobRequest.Model? = nil,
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

extension LangSmith.CreateRunClusteringJobRequest.Sample {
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

extension LangSmith.CreateRunClusteringJobRequest.Model {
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

extension LangSmith.CreateRunClusteringJobRequest {
    public enum Sample: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension LangSmith.CreateRunClusteringJobRequest {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openai
        case anthropic
        case other(String)
    }
}

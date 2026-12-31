public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SavedRunClusteringJobRequest: Hashable, Sendable, JSON.Coded {
        public var model: LangSmith.SavedRunClusteringJobRequest.Model
        public var name: String?
        public var lastNHours: Int64?
        public var startTime: String?
        public var endTime: String?
        public var hierarchy: [Int64]?
        public var partitions: [String: String]?
        public var sample: LangSmith.SavedRunClusteringJobRequest.Sample?
        public var summaryPrompt: String?
        public var filter: String?
        public var attributeSchemas: JSON?
        public var userContext: [String: String]?
        public var clusterModel: String?
        public var summaryModel: String?

        public init(
            model: LangSmith.SavedRunClusteringJobRequest.Model,
            name: String? = nil,
            lastNHours: Int64? = nil,
            startTime: String? = nil,
            endTime: String? = nil,
            hierarchy: [Int64]? = nil,
            partitions: [String: String]? = nil,
            sample: LangSmith.SavedRunClusteringJobRequest.Sample? = nil,
            summaryPrompt: String? = nil,
            filter: String? = nil,
            attributeSchemas: JSON? = nil,
            userContext: [String: String]? = nil,
            clusterModel: String? = nil,
            summaryModel: String? = nil
        ) {
            self.model = model
            self.name = name
            self.lastNHours = lastNHours
            self.startTime = startTime
            self.endTime = endTime
            self.hierarchy = hierarchy
            self.partitions = partitions
            self.sample = sample
            self.summaryPrompt = summaryPrompt
            self.filter = filter
            self.attributeSchemas = attributeSchemas
            self.userContext = userContext
            self.clusterModel = clusterModel
            self.summaryModel = summaryModel
        }
    }
}

extension LangSmith.SavedRunClusteringJobRequest.Sample {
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

extension LangSmith.SavedRunClusteringJobRequest.Model {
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

extension LangSmith.SavedRunClusteringJobRequest {
    public enum Sample: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension LangSmith.SavedRunClusteringJobRequest {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openai
        case anthropic
        case other(String)
    }
}

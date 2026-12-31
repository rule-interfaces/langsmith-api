public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusteringJobConfigResponse: Hashable, Sendable, JSON.Coded {
        public var id: LangSmith.ClusteringJobConfigResponse.Id
        public var name: String
        public var config: LangSmith.SavedRunClusteringJobRequest
        public var prebuilt: Bool
        public var description: String?
        public var scheduleCron: String?

        public init(
            id: LangSmith.ClusteringJobConfigResponse.Id,
            name: String,
            config: LangSmith.SavedRunClusteringJobRequest,
            prebuilt: Bool,
            description: String? = nil,
            scheduleCron: String? = nil
        ) {
            self.id = id
            self.name = name
            self.config = config
            self.prebuilt = prebuilt
            self.description = description
            self.scheduleCron = scheduleCron
        }
    }
}

extension LangSmith.ClusteringJobConfigResponse.Id {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .uuid(try Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .uuid(let value): try Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.ClusteringJobConfigResponse {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case uuid(Coder::Coder.Text<IETF.RFC.`9562`.UUID>)
        indirect case text(String)
        case other(JSON)
    }
}

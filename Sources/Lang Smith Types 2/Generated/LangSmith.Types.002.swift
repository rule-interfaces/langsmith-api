public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateClusteringJobConfigResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var config: LangSmith.SavedRunClusteringJobRequest
        public var description: String?
        public var scheduleCron: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, config: LangSmith.SavedRunClusteringJobRequest, description: String? = nil, scheduleCron: String? = nil) {
            self.id = id
            self.name = name
            self.config = config
            self.description = description
            self.scheduleCron = scheduleCron
        }
    }
}

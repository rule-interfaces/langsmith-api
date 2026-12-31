public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartFilterByDataset: Hashable, Sendable, JSON.Coded {
        public let sourceType: LangSmith.CustomChartFilterByDataset.SourceType
        public var datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.datasetIds = datasetIds
            self.sourceType = .dataset
        }

        private init(sourceType: LangSmith.CustomChartFilterByDataset.SourceType, datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.sourceType = sourceType
            self.datasetIds = datasetIds
        }
    }
}

extension LangSmith.CustomChartFilterByDataset.SourceType {
    public var description: String { rawValue }
}

extension LangSmith.CustomChartFilterByDataset {
    public enum SourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataset
    }
}

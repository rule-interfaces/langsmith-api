public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTextBlock: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let chartType: LangSmith.CustomTextBlock.ChartType
        public var markdown: String
        public var index: Int64
        public var metadata: JSON?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, markdown: String, index: Int64, metadata: JSON? = nil) {
            self.id = id
            self.markdown = markdown
            self.index = index
            self.metadata = metadata
            self.chartType = .text
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, chartType: LangSmith.CustomTextBlock.ChartType, markdown: String, index: Int64, metadata: JSON?) {
            self.id = id
            self.chartType = chartType
            self.markdown = markdown
            self.index = index
            self.metadata = metadata
        }
    }
}

extension LangSmith.CustomTextBlock.ChartType {
    public var description: String { rawValue }
}

extension LangSmith.CustomTextBlock {
    public enum ChartType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

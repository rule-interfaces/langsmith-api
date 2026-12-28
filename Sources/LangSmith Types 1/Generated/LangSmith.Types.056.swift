public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTextBlockCreate: Hashable, Sendable, JSON.Coded {
        public let chartType: LangSmith.CustomTextBlockCreate.ChartType
        public var sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var markdown: String
        public var index: Int64?
        public var metadata: JSON?

        public init(sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, markdown: String, index: Int64? = nil, metadata: JSON? = nil) {
            self.sectionId = sectionId
            self.markdown = markdown
            self.index = index
            self.metadata = metadata
            self.chartType = .text
        }

        private init(chartType: LangSmith.CustomTextBlockCreate.ChartType, sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, markdown: String, index: Int64?, metadata: JSON?) {
            self.chartType = chartType
            self.sectionId = sectionId
            self.markdown = markdown
            self.index = index
            self.metadata = metadata
        }
    }
}

extension LangSmith.CustomTextBlockCreate.ChartType {
    public var description: String { rawValue }
}

extension LangSmith.CustomTextBlockCreate {
    public enum ChartType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

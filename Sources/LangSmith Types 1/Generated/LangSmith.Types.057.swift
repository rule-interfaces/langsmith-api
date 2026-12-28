public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTextBlockResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let chartType: LangSmith.CustomTextBlockResponse.ChartType
        public var markdown: String
        public var index: Int64
        public var sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var metadata: JSON?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, markdown: String, index: Int64, sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, metadata: JSON? = nil) {
            self.id = id
            self.markdown = markdown
            self.index = index
            self.sectionId = sectionId
            self.metadata = metadata
            self.chartType = .text
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            chartType: LangSmith.CustomTextBlockResponse.ChartType,
            markdown: String,
            index: Int64,
            sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            metadata: JSON?
        ) {
            self.id = id
            self.chartType = chartType
            self.markdown = markdown
            self.index = index
            self.sectionId = sectionId
            self.metadata = metadata
        }
    }
}

extension LangSmith.CustomTextBlockResponse.ChartType {
    public var description: String { rawValue }
}

extension LangSmith.CustomTextBlockResponse {
    public enum ChartType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

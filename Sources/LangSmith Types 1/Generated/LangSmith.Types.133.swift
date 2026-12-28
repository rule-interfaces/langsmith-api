public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartFilterByTracingProject: Hashable, Sendable, JSON.Coded {
        public let sourceType: LangSmith.CustomChartFilterByTracingProject.SourceType
        public var projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var runFilter: String?
        public var traceFilter: String?
        public var treeFilter: String?

        public init(projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], runFilter: String? = nil, traceFilter: String? = nil, treeFilter: String? = nil) {
            self.projectIds = projectIds
            self.runFilter = runFilter
            self.traceFilter = traceFilter
            self.treeFilter = treeFilter
            self.sourceType = .tracingProject
        }

        private init(
            sourceType: LangSmith.CustomChartFilterByTracingProject.SourceType,
            projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            runFilter: String?,
            traceFilter: String?,
            treeFilter: String?
        ) {
            self.sourceType = sourceType
            self.projectIds = projectIds
            self.runFilter = runFilter
            self.traceFilter = traceFilter
            self.treeFilter = treeFilter
        }
    }
}

extension LangSmith.CustomChartFilterByTracingProject.SourceType {
    public var description: String { rawValue }
}

extension LangSmith.CustomChartFilterByTracingProject {
    public enum SourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tracingProject = "tracing_project"
    }
}

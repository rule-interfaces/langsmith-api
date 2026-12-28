public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetTransformation: Hashable, Sendable, JSON.Coded {
        public var path: [String]
        public var transformationType: LangSmith.DatasetTransformation.TransformationType

        public init(path: [String], transformationType: LangSmith.DatasetTransformation.TransformationType) {
            self.path = path
            self.transformationType = transformationType
        }
    }
}

extension LangSmith.DatasetTransformation.TransformationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "convert_to_openai_message": .convertToOpenaiMessage
            case "convert_to_openai_tool": .convertToOpenaiTool
            case "remove_system_messages": .removeSystemMessages
            case "remove_extra_fields": .removeExtraFields
            case "extract_tools_from_run": .extractToolsFromRun
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .convertToOpenaiMessage: "convert_to_openai_message"
        case .convertToOpenaiTool: "convert_to_openai_tool"
        case .removeSystemMessages: "remove_system_messages"
        case .removeExtraFields: "remove_extra_fields"
        case .extractToolsFromRun: "extract_tools_from_run"
        case .other(let value): value
        }
    }
}

extension LangSmith.DatasetTransformation {
    public enum TransformationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case convertToOpenaiMessage
        case convertToOpenaiTool
        case removeSystemMessages
        case removeExtraFields
        case extractToolsFromRun
        case other(String)
    }
}

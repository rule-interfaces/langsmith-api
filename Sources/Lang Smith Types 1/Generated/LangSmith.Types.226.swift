public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryLatestSelector: Hashable, Sendable, JSON.Coded {
        public let type: LangSmith.DirectoryLatestSelector.TypeValue

        public init() {
            self.type = .latest
        }

        private init(type: LangSmith.DirectoryLatestSelector.TypeValue) {
            self.type = type
        }
    }
}

extension LangSmith.DirectoryLatestSelector.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.DirectoryLatestSelector {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case latest = "LATEST"
    }
}

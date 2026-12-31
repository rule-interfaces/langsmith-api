public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiCommandHistoryOutputEvent: Hashable, Sendable, JSON.Coded {
        public var dataOffsetBytes: Int64?
        public var sizeBytes: Int64?
        public var stream: LangSmith.SandboxapiCommandHistoryOutputEvent.Stream?
        public var timestampMicros: Int64?

        public init(dataOffsetBytes: Int64? = nil, sizeBytes: Int64? = nil, stream: LangSmith.SandboxapiCommandHistoryOutputEvent.Stream? = nil, timestampMicros: Int64? = nil) {
            self.dataOffsetBytes = dataOffsetBytes
            self.sizeBytes = sizeBytes
            self.stream = stream
            self.timestampMicros = timestampMicros
        }
    }
}

extension LangSmith.SandboxapiCommandHistoryOutputEvent.Stream {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STDOUT": .stdout
            case "STDERR": .stderr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stdout: "STDOUT"
        case .stderr: "STDERR"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxapiCommandHistoryOutputEvent {
    public enum Stream: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stdout
        case stderr
        case other(String)
    }
}

public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedSSEEvent: Hashable, Sendable, JSON.Coded {
        public var event: LangSmith.SharedSSEEvent.Event
        public var data: String

        public init(event: LangSmith.SharedSSEEvent.Event, data: String) {
            self.event = event
            self.data = data
        }
    }
}

extension LangSmith.SharedSSEEvent.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "data": .data
            case "end": .end
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .data: "data"
        case .end: "end"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension LangSmith.SharedSSEEvent {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case data
        case end
        case error
        case other(String)
    }
}

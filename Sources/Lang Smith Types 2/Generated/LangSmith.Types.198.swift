public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TracerSessionsDeleteSessionStatus: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: LangSmith.TracerSessionsDeleteSessionStatus.Status
        public var description: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, status: LangSmith.TracerSessionsDeleteSessionStatus.Status, description: String? = nil) {
            self.id = id
            self.status = status
            self.description = description
        }
    }
}

extension LangSmith.TracerSessionsDeleteSessionStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELETED": .deleted
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deleted: "DELETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension LangSmith.TracerSessionsDeleteSessionStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleted
        case failed
        case other(String)
    }
}

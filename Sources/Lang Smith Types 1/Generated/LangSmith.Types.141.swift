public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExamplesBulkUpdateMetadataStatus: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: LangSmith.ExamplesBulkUpdateMetadataStatus.Status
        public var description: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, status: LangSmith.ExamplesBulkUpdateMetadataStatus.Status, description: String? = nil) {
            self.id = id
            self.status = status
            self.description = description
        }
    }
}

extension LangSmith.ExamplesBulkUpdateMetadataStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UPDATED": .updated
            case "NOT_FOUND": .notFound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .updated: "UPDATED"
        case .notFound: "NOT_FOUND"
        case .other(let value): value
        }
    }
}

extension LangSmith.ExamplesBulkUpdateMetadataStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case updated
        case notFound
        case other(String)
    }
}

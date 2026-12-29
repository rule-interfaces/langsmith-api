import Coder_Macros
public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var detail: JSON?
        public var error: JSON?
        public var errorDescription: String?
        @Named("error_class")
        public var kind: String?
        public var code: JSON?
        public var message: String?
        public var title: String?

        public init(
            detail: JSON? = nil,
            error: JSON? = nil,
            errorDescription: String? = nil,
            kind: String? = nil,
            code: JSON? = nil,
            message: String? = nil,
            title: String? = nil
        ) {
            self.detail = detail
            self.error = error
            self.errorDescription = errorDescription
            self.kind = kind
            self.code = code
            self.message = message
            self.title = title
        }
    }
}

extension LangSmith.Failure.Explanation {
    public var identifier: String? { String(code) ?? kind }

    public var reason: String? {
        if let text = String(detail) { return text }
        if let detail {
            if let entries = detail.array {
                let texts = entries.compactMap { String(Optional($0)) ?? Self.member("msg", of: $0) }
                if !texts.isEmpty { return texts.joined(separator: "; ") }
            }
            if let text = Self.member("message", of: detail) ?? Self.member("error", of: detail) { return text }
        }
        return String(error) ?? errorDescription ?? message ?? title
    }

    private static func member(_ name: String, of json: JSON) -> String? {
        String(json.object?.first { $0.key == name }?.value)
    }
}

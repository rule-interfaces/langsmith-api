import Coder_Macros
public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Product_Macro

extension LangSmith.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @Memberwise
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var detail: JSON?
        public var error: JSON?
        public var errorDescription: String?
        @Named("error_class")
        public var kind: String? = nil
        public var code: JSON?
        public var message: String?
        public var title: String?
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

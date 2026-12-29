public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesBrowserResponse: Hashable, Sendable, JSON.Coded {
        public var attachments: [LangSmith.SandboxesBrowserAttachment]?
        public var hidpi: Bool?
        public var id: String?
        public var name: String?
        public var status: String?

        public init(attachments: [LangSmith.SandboxesBrowserAttachment]? = nil, hidpi: Bool? = nil, id: String? = nil, name: String? = nil, status: String? = nil) {
            self.attachments = attachments
            self.hidpi = hidpi
            self.id = id
            self.name = name
            self.status = status
        }
    }
}

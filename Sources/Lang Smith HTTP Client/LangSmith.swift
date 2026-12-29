#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Lang_Smith

    extension LangSmith {
        public static func origin(of region: LangSmith.Region) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            switch region {
            case .us: try IETF.RFC.`3986`.URI("https://api.smith.langchain.com")
            case .eu: try IETF.RFC.`3986`.URI("https://eu.api.smith.langchain.com")
            case .apac: try IETF.RFC.`3986`.URI("https://apac.api.smith.langchain.com")
            case .aws: try IETF.RFC.`3986`.URI("https://aws.api.smith.langchain.com")
            case .azure: try IETF.RFC.`3986`.URI("https://azure.api.smith.langchain.com")
            }
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: LangSmith.Key,
            workspace: LangSmith.Workspace.ID? = nil,
            organization: LangSmith.Organization.ID? = nil,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            var keyed =
                client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: LangSmith.Key.field, value: try .init(key.description)))
            if let workspace {
                keyed = keyed.header(IETF.RFC.`9110`.Field(name: LangSmith.Workspace.ID.field, value: try .init(workspace.description)))
            }
            if let organization {
                keyed = keyed.header(IETF.RFC.`9110`.Field(name: LangSmith.Organization.ID.field, value: try .init(organization.description)))
            }
            return keyed
        }
    }
#endif

# langsmith-api

An unofficial interface for the LangChain API. Not affiliated with or endorsed by LangChain.

An unofficial Swift interface for the LangSmith API, written from LangChain's own description.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/langsmith-api", branch: "main")`
- `.product(name: "Lang Smith", package: "langsmith-api")`
- `.product(name: "Lang Smith HTTP Client", package: "langsmith-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Lang Smith Test Support", package: "langsmith-api")`

## Products

- `Lang Smith` (library)
- `Lang Smith HTTP Client` (library)
- `Lang Smith Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `LangSmithContracts.API.Auth.Public`

- `get()`: `GET /auth/public`

### `LangSmithContracts.API.AwsMarketplace.Register`

- `callAsFunction(_:)`: `POST /aws-marketplace/register`

### `LangSmithContracts.API.Me.Providers`

- `get(providerType:)`: `GET /me/providers/{providerType}`

### `LangSmithContracts.API.Oauth.Authorize`

- `get(_:)`: `GET /oauth/authorize`

### `LangSmithContracts.API.Oauth.Authorize.Approve`

- `callAsFunction(_:)`: `POST /oauth/authorize/approve`

### `LangSmithContracts.API.Oauth.Client`

- `get(clientId:)`: `GET /oauth/client/{clientId}`

### `LangSmithContracts.API.Oauth.Device.Authorize`

- `create(_:)`: `POST /oauth/device/authorize`

### `LangSmithContracts.API.Oauth.Device.Code`

- `create(_:)`: `POST /oauth/device/code`

### `LangSmithContracts.API.Oauth.Register`

- `callAsFunction(_:)`: `POST /oauth/register`

### `LangSmithContracts.API.Oauth.Revoke`

- `callAsFunction(_:)`: `POST /oauth/revoke`

### `LangSmithContracts.API.Oauth.Token`

- `create(_:)`: `POST /oauth/token`

### `LangSmithContracts.API.Orgs.Current.DataPlanes`

- `get(_:)`: `GET /orgs/current/data-planes`
- `create(_:)`: `POST /orgs/current/data-planes`
- `get(id:)`: `GET /orgs/current/data-planes/{id}`
- `update(id:_:)`: `PATCH /orgs/current/data-planes/{id}`
- `delete(id:)`: `DELETE /orgs/current/data-planes/{id}`

### `LangSmithContracts.API.Repos.Tags.History`

- `list(owner:repo:tagName:_:)`: `GET /repos/{owner}/{repo}/tags/{tagName}/history`

### `LangSmithContracts.API.Userinfo`

- `get()`: `GET /userinfo`

### `LangSmithContracts.API.V2.AiSearch.Parse`

- `callAsFunction(_:)`: `POST /api/v2/ai-search/parse`

### `LangSmithContracts.API.V2.CustomApps`

- `list(_:)`: `GET /api/v2/custom-apps`
- `create(_:)`: `POST /api/v2/custom-apps`
- `get(customAppId:_:)`: `GET /api/v2/custom-apps/{customAppId}`
- `update(customAppId:_:)`: `PATCH /api/v2/custom-apps/{customAppId}`
- `delete(customAppId:)`: `DELETE /api/v2/custom-apps/{customAppId}`

### `LangSmithContracts.API.V2.Datasets`

- `list(_:)`: `GET /api/v2/datasets`
- `experimentRuns(datasetId:_:)`: `POST /api/v2/datasets/{datasetId}/experiment-runs`

### `LangSmithContracts.API.V2.Datasets.Public`

- `experimentRuns(shareToken:_:)`: `POST /api/v2/datasets/public/{shareToken}/experiment-runs`

### `LangSmithContracts.API.V2.Datasets.Versions`

- `list(datasetId:_:)`: `GET /api/v2/datasets/{datasetId}/versions`

### `LangSmithContracts.API.V2.Platform.BulkExports`

- `list(_:)`: `GET /api/v2/platform/bulk-exports`

### `LangSmithContracts.API.V2.Platform.BulkExports.Destinations`

- `list(_:)`: `GET /api/v2/platform/bulk-exports/destinations`

### `LangSmithContracts.API.V2.Platform.BulkExports.Runs`

- `list(bulkExportId:_:)`: `GET /api/v2/platform/bulk-exports/{bulkExportId}/runs`

### `LangSmithContracts.API.V2.Platform.GatewayPolicies`

- `list(_:)`: `GET /api/v2/platform/gateway-policies`

### `LangSmithContracts.API.V2.PlaygroundSettings`

- `list(_:)`: `GET /api/v2/playground-settings`

### `LangSmithContracts.API.V2.Public.Run`

- `get(shareToken:runId:_:)`: `GET /api/v2/public/{shareToken}/run/{runId}`

### `LangSmithContracts.API.V2.Public.Runs.Query`

- `callAsFunction(shareToken:_:)`: `POST /api/v2/public/{shareToken}/runs/query`

### `LangSmithContracts.API.V2.Public.Threads`

- `get(shareToken:)`: `GET /api/v2/public/threads/{shareToken}`

### `LangSmithContracts.API.V2.Public.Threads.Messages`

- `get(shareToken:_:)`: `GET /api/v2/public/threads/{shareToken}/messages`

### `LangSmithContracts.API.V2.Public.Threads.Runs`

- `get(shareToken:runId:_:)`: `GET /api/v2/public/threads/{shareToken}/runs/{runId}`

### `LangSmithContracts.API.V2.Public.Threads.Stats`

- `getStream(shareToken:_:)`: `GET /api/v2/public/threads/{shareToken}/stats`
- `get(shareToken:_:)`: `GET /api/v2/public/threads/{shareToken}/stats`

### `LangSmithContracts.API.V2.Public.Threads.Traces`

- `list(shareToken:_:)`: `GET /api/v2/public/threads/{shareToken}/traces`

### `LangSmithContracts.API.V2.Public.Threads.Traces.Runs`

- `getStream(shareToken:traceId:_:)`: `GET /api/v2/public/threads/{shareToken}/traces/{traceId}/runs`
- `get(shareToken:traceId:_:)`: `GET /api/v2/public/threads/{shareToken}/traces/{traceId}/runs`

### `LangSmithContracts.API.V2.Runs`

- `get(runId:_:)`: `GET /api/v2/runs/{runId}`
- `shareRunId(runId:_:)`: `POST /api/v2/runs/{runId}/share`

### `LangSmithContracts.API.V2.Runs.Query`

- `stream(_:)`: `POST /api/v2/runs/query`
- `callAsFunction(_:)`: `POST /api/v2/runs/query`

### `LangSmithContracts.API.V2.Runs.Rules`

- `list(_:)`: `GET /api/v2/runs/rules`

### `LangSmithContracts.API.V2.Runs.Share`

- `delete(traceId:_:)`: `DELETE /api/v2/runs/{traceId}/share`

### `LangSmithContracts.API.V2.Runs.Url`

- `get(runId:_:)`: `GET /api/v2/runs/{runId}/url`

### `LangSmithContracts.API.V2.Runs.Users.Query`

- `callAsFunction(_:)`: `POST /api/v2/runs/users/query`

### `LangSmithContracts.API.V2.Sandboxes`

- `glob(sandboxId:_:)`: `POST /api/v2/sandboxes/{sandboxId}/glob`
- `grep(sandboxId:_:)`: `POST /api/v2/sandboxes/{sandboxId}/grep`
- `upload(sandboxId:_:_:)`: `POST /api/v2/sandboxes/{sandboxId}/upload`

### `LangSmithContracts.API.V2.Sandboxes.Boxes`

- `get(_:)`: `GET /api/v2/sandboxes/boxes`
- `create(_:)`: `POST /api/v2/sandboxes/boxes`
- `get(name:)`: `GET /api/v2/sandboxes/boxes/{name}`
- `update(name:_:)`: `PATCH /api/v2/sandboxes/boxes/{name}`
- `delete(name:)`: `DELETE /api/v2/sandboxes/boxes/{name}`
- `downloadUrl(name:_:)`: `POST /api/v2/sandboxes/boxes/{name}/download-url`
- `serviceUrl(name:_:)`: `POST /api/v2/sandboxes/boxes/{name}/service-url`
- `snapshot(name:_:)`: `POST /api/v2/sandboxes/boxes/{name}/snapshot`
- `start(name:_:)`: `POST /api/v2/sandboxes/boxes/{name}/start`
- `stop(name:)`: `POST /api/v2/sandboxes/boxes/{name}/stop`

### `LangSmithContracts.API.V2.Sandboxes.Boxes.BatchDelete`

- `callAsFunction(_:)`: `POST /api/v2/sandboxes/boxes/batch-delete`

### `LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls`

- `list(name:_:)`: `GET /api/v2/sandboxes/boxes/{name}/service-urls`
- `delete(name:_:)`: `DELETE /api/v2/sandboxes/boxes/{name}/service-urls`

### `LangSmithContracts.API.V2.Sandboxes.Boxes.Status`

- `get(name:)`: `GET /api/v2/sandboxes/boxes/{name}/status`

### `LangSmithContracts.API.V2.Sandboxes.Browsers`

- `create(_:)`: `POST /api/v2/sandboxes/browsers`
- `get(name:)`: `GET /api/v2/sandboxes/browsers/{name}`

### `LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments`

- `create(name:_:)`: `POST /api/v2/sandboxes/browsers/{name}/attachments`
- `update(name:attachmentId:_:)`: `PATCH /api/v2/sandboxes/browsers/{name}/attachments/{attachmentId}`
- `delete(name:attachmentId:)`: `DELETE /api/v2/sandboxes/browsers/{name}/attachments/{attachmentId}`
- `controller(name:attachmentId:_:)`: `POST /api/v2/sandboxes/browsers/{name}/attachments/{attachmentId}/controller`
- `links(name:attachmentId:_:)`: `POST /api/v2/sandboxes/browsers/{name}/attachments/{attachmentId}/links`

### `LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs`

- `create(name:attachmentId:_:)`: `POST /api/v2/sandboxes/browsers/{name}/attachments/{attachmentId}/tabs`
- `delete(name:attachmentId:tabId:)`: `DELETE /api/v2/sandboxes/browsers/{name}/attachments/{attachmentId}/tabs/{tabId}`

### `LangSmithContracts.API.V2.Sandboxes.Browsers.Extensions.Load`

- `callAsFunction(name:)`: `POST /api/v2/sandboxes/browsers/{name}/extensions/load`

### `LangSmithContracts.API.V2.Sandboxes.Commands`

- `get(sandboxId:commandId:)`: `GET /api/v2/sandboxes/{sandboxId}/commands/{commandId}`

### `LangSmithContracts.API.V2.Sandboxes.Commands.Output`

- `get(sandboxId:commandId:_:)`: `GET /api/v2/sandboxes/{sandboxId}/commands/{commandId}/output`

### `LangSmithContracts.API.V2.Sandboxes.Commands.Query`

- `callAsFunction(sandboxId:_:)`: `POST /api/v2/sandboxes/{sandboxId}/commands/query`

### `LangSmithContracts.API.V2.Sandboxes.Download`

- `get(sandboxId:_:_:)`: `GET /api/v2/sandboxes/{sandboxId}/download`
- `head(sandboxId:_:_:)`: `HEAD /api/v2/sandboxes/{sandboxId}/download`

### `LangSmithContracts.API.V2.Sandboxes.Execute`

- `callAsFunction(sandboxId:_:)`: `POST /api/v2/sandboxes/{sandboxId}/execute`

### `LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Kill`

- `callAsFunction(sandboxId:_:)`: `POST /api/v2/sandboxes/{sandboxId}/execute/stream/kill`

### `LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Resume`

- `callAsFunction(sandboxId:_:)`: `POST /api/v2/sandboxes/{sandboxId}/execute/stream/resume`

### `LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Start`

- `callAsFunction(sandboxId:_:)`: `POST /api/v2/sandboxes/{sandboxId}/execute/stream/start`

### `LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin`

- `callAsFunction(sandboxId:_:_:)`: `POST /api/v2/sandboxes/{sandboxId}/execute/stream/stdin`

### `LangSmithContracts.API.V2.Sandboxes.Execute.Ws`

- `get(sandboxId:)`: `GET /api/v2/sandboxes/{sandboxId}/execute/ws`

### `LangSmithContracts.API.V2.Sandboxes.NetworkLogs`

- `get(sandboxId:activityId:)`: `GET /api/v2/sandboxes/{sandboxId}/network-logs/{activityId}`

### `LangSmithContracts.API.V2.Sandboxes.NetworkLogs.Query`

- `callAsFunction(sandboxId:_:)`: `POST /api/v2/sandboxes/{sandboxId}/network-logs/query`

### `LangSmithContracts.API.V2.Sandboxes.Registries`

- `get(_:)`: `GET /api/v2/sandboxes/registries`
- `create(_:)`: `POST /api/v2/sandboxes/registries`
- `get(name:)`: `GET /api/v2/sandboxes/registries/{name}`
- `update(name:_:)`: `PATCH /api/v2/sandboxes/registries/{name}`
- `delete(name:)`: `DELETE /api/v2/sandboxes/registries/{name}`

### `LangSmithContracts.API.V2.Sandboxes.Snapshots`

- `get(_:)`: `GET /api/v2/sandboxes/snapshots`
- `create(_:)`: `POST /api/v2/sandboxes/snapshots`
- `get(snapshotId:)`: `GET /api/v2/sandboxes/snapshots/{snapshotId}`
- `delete(snapshotId:)`: `DELETE /api/v2/sandboxes/snapshots/{snapshotId}`

### `LangSmithContracts.API.V2.Sandboxes.SnapshotsByName`

- `get(name:)`: `GET /api/v2/sandboxes/snapshots-by-name/{name}`

### `LangSmithContracts.API.V2.Sandboxes.Tunnel`

- `get(sandboxId:_:)`: `GET /api/v2/sandboxes/{sandboxId}/tunnel`

### `LangSmithContracts.API.V2.Sandboxes.Usage`

- `get()`: `GET /api/v2/sandboxes/usage`

### `LangSmithContracts.API.V2.Sandboxes.Usage.Costs`

- `list(_:)`: `GET /api/v2/sandboxes/usage/costs`

### `LangSmithContracts.API.V2.Sandboxes.Volumes`

- `list(_:)`: `GET /api/v2/sandboxes/volumes`
- `create(_:)`: `POST /api/v2/sandboxes/volumes`
- `get(volume:)`: `GET /api/v2/sandboxes/volumes/{volume}`
- `update(volume:_:)`: `PATCH /api/v2/sandboxes/volumes/{volume}`
- `delete(volume:)`: `DELETE /api/v2/sandboxes/volumes/{volume}`
- `clone(volume:_:)`: `POST /api/v2/sandboxes/volumes/{volume}/clone`

### `LangSmithContracts.API.V2.Sessions`

- `list(_:)`: `GET /api/v2/sessions`
- `create(_:_:)`: `POST /api/v2/sessions`
- `delete(_:)`: `DELETE /api/v2/sessions`
- `get(sessionId:_:)`: `GET /api/v2/sessions/{sessionId}`
- `update(sessionId:_:)`: `PATCH /api/v2/sessions/{sessionId}`
- `delete(sessionId:)`: `DELETE /api/v2/sessions/{sessionId}`

### `LangSmithContracts.API.V2.Sessions.Views`

- `list(sessionId:_:)`: `GET /api/v2/sessions/{sessionId}/views`

### `LangSmithContracts.API.V2.Sql.Query`

- `stream(_:_:)`: `POST /v2/sql/query`
- `callAsFunction(_:_:)`: `POST /v2/sql/query`

### `LangSmithContracts.API.V2.Threads.Query`

- `stream(_:)`: `POST /api/v2/threads/query`
- `callAsFunction(_:)`: `POST /api/v2/threads/query`

### `LangSmithContracts.API.V2.Threads.Share`

- `get(threadId:_:)`: `GET /api/v2/threads/{threadId}/share`
- `create(threadId:_:)`: `POST /api/v2/threads/{threadId}/share`
- `delete(threadId:_:)`: `DELETE /api/v2/threads/{threadId}/share`

### `LangSmithContracts.API.V2.Threads.Stats`

- `callAsFunction(_:)`: `POST /api/v2/threads/stats`
- `get(threadId:_:)`: `GET /api/v2/threads/{threadId}/stats`

### `LangSmithContracts.API.V2.Threads.Traces`

- `list(threadId:_:)`: `GET /api/v2/threads/{threadId}/traces`

### `LangSmithContracts.API.V2.Traces.Query`

- `stream(_:)`: `POST /api/v2/traces/query`
- `callAsFunction(_:)`: `POST /api/v2/traces/query`

### `LangSmithContracts.API.V2.Traces.Runs`

- `list(traceId:_:)`: `GET /api/v2/traces/{traceId}/runs`

### `LangSmithContracts.API.V2.Workspaces`

- `list(_:)`: `GET /api/v2/workspaces`

### `LangSmithContracts.API.V2.Workspaces.Current.Secrets`

- `list(_:)`: `GET /api/v2/workspaces/current/secrets`

### `LangSmithContracts.API.WellKnown.OauthAuthorizationServer`

- `get()`: `GET /.well-known/oauth-authorization-server`

### `LangSmithContracts.API.WellKnown.OpenidConfiguration`

- `get()`: `GET /.well-known/openid-configuration`

### `LangSmithContracts.API.Workspaces.Current.TtlSettings`

- `get()`: `GET /workspaces/current/ttl-settings`
- `replace(_:)`: `PUT /workspaces/current/ttl-settings`

### `LangSmithContracts1.V1.AuditLogs`

- `list(_:)`: `GET /api/v1/audit-logs`

### `LangSmithContracts1.V1.AuditLogs.Operations`

- `get()`: `GET /api/v1/audit-logs/operations`

### `LangSmithContracts1.V1.Info`

- `get()`: `GET /api/v1/info`

### `LangSmithContracts1.V1.Info.Health`

- `get()`: `GET /api/v1/info/health`

### `LangSmithContracts1.V1.Orgs`

- `list(_:)`: `GET /api/v1/orgs`
- `create(_:)`: `POST /api/v1/orgs`
- `delete(organizationId:)`: `DELETE /api/v1/orgs/{organizationId}`

### `LangSmithContracts1.V1.Orgs.Current`

- `get()`: `GET /api/v1/orgs/current`

### `LangSmithContracts1.V1.Orgs.Current.Billing`

- `get()`: `GET /api/v1/orgs/current/billing`

### `LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage`

- `get(_:)`: `GET /api/v1/orgs/current/billing/granular-usage`

### `LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export`

- `get(_:)`: `GET /api/v1/orgs/current/billing/granular-usage/export`

### `LangSmithContracts1.V1.Orgs.Current.Billing.Usage`

- `list(_:)`: `GET /api/v1/orgs/current/billing/usage`

### `LangSmithContracts1.V1.Orgs.Current.BusinessInfo`

- `get()`: `GET /api/v1/orgs/current/business-info`
- `create(_:)`: `POST /api/v1/orgs/current/business-info`

### `LangSmithContracts1.V1.Orgs.Current.Dashboard`

- `get(_:)`: `GET /api/v1/orgs/current/dashboard`

### `LangSmithContracts1.V1.Orgs.Current.Info`

- `get()`: `GET /api/v1/orgs/current/info`
- `update(_:)`: `PATCH /api/v1/orgs/current/info`

### `LangSmithContracts1.V1.Orgs.Current.LoginMethods`

- `update(_:)`: `PATCH /api/v1/orgs/current/login-methods`

### `LangSmithContracts1.V1.Orgs.Current.Members`

- `get()`: `GET /api/v1/orgs/current/members`
- `create(_:)`: `POST /api/v1/orgs/current/members`
- `update(identityId:_:)`: `PATCH /api/v1/orgs/current/members/{identityId}`
- `delete(identityId:)`: `DELETE /api/v1/orgs/current/members/{identityId}`

### `LangSmithContracts1.V1.Orgs.Current.Members.Active`

- `list(_:)`: `GET /api/v1/orgs/current/members/active`

### `LangSmithContracts1.V1.Orgs.Current.Members.Basic.Batch`

- `create(_:)`: `POST /api/v1/orgs/current/members/basic/batch`

### `LangSmithContracts1.V1.Orgs.Current.Members.Batch`

- `create(_:)`: `POST /api/v1/orgs/current/members/batch`

### `LangSmithContracts1.V1.Orgs.Current.Members.Pending`

- `list(_:)`: `GET /api/v1/orgs/current/members/pending`
- `update(identityId:_:)`: `PATCH /api/v1/orgs/current/members/{identityId}/pending`
- `delete(identityId:)`: `DELETE /api/v1/orgs/current/members/{identityId}/pending`

### `LangSmithContracts1.V1.Orgs.Current.Members.PersonalAccessTokens`

- `list(_:)`: `GET /api/v1/orgs/current/members/personal-access-tokens`

### `LangSmithContracts1.V1.Orgs.Current.ModelPriceMap`

- `list(_:)`: `GET /api/v1/orgs/current/model-price-map`
- `create(_:)`: `POST /api/v1/orgs/current/model-price-map`
- `get(id:)`: `GET /api/v1/orgs/current/model-price-map/{id}`
- `replace(id:_:)`: `PUT /api/v1/orgs/current/model-price-map/{id}`
- `delete(id:)`: `DELETE /api/v1/orgs/current/model-price-map/{id}`

### `LangSmithContracts1.V1.Orgs.Current.PaymentMethod`

- `create(_:)`: `POST /api/v1/orgs/current/payment-method`

### `LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens`

- `list(_:)`: `GET /api/v1/orgs/current/personal-access-tokens`
- `create(_:)`: `POST /api/v1/orgs/current/personal-access-tokens`
- `delete(patId:)`: `DELETE /api/v1/orgs/current/personal-access-tokens/{patId}`

### `LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Revocation`

- `create(patId:)`: `POST /api/v1/orgs/current/personal-access-tokens/{patId}/revocation`
- `delete(patId:)`: `DELETE /api/v1/orgs/current/personal-access-tokens/{patId}/revocation`

### `LangSmithContracts1.V1.Orgs.Current.Plan`

- `create(_:)`: `POST /api/v1/orgs/current/plan`

### `LangSmithContracts1.V1.Orgs.Current.Roles`

- `list(_:)`: `GET /api/v1/orgs/current/roles`
- `create(_:)`: `POST /api/v1/orgs/current/roles`
- `update(roleId:_:)`: `PATCH /api/v1/orgs/current/roles/{roleId}`
- `delete(roleId:)`: `DELETE /api/v1/orgs/current/roles/{roleId}`

### `LangSmithContracts1.V1.Orgs.Current.Roles.Restriction`

- `replace(roleId:_:)`: `PUT /api/v1/orgs/current/roles/{roleId}/restriction`

### `LangSmithContracts1.V1.Orgs.Current.ServiceKeys`

- `list(_:)`: `GET /api/v1/orgs/current/service-keys`
- `create(_:)`: `POST /api/v1/orgs/current/service-keys`
- `update(apiKeyId:_:)`: `PATCH /api/v1/orgs/current/service-keys/{apiKeyId}`
- `delete(apiKeyId:)`: `DELETE /api/v1/orgs/current/service-keys/{apiKeyId}`

### `LangSmithContracts1.V1.Orgs.Current.SetDefaultSsoProvision`

- `callAsFunction()`: `POST /api/v1/orgs/current/set-default-sso-provision`

### `LangSmithContracts1.V1.Orgs.Current.Setup`

- `callAsFunction()`: `POST /api/v1/orgs/current/setup`

### `LangSmithContracts1.V1.Orgs.Current.SsoSettings`

- `list()`: `GET /api/v1/orgs/current/sso-settings`
- `create(_:)`: `POST /api/v1/orgs/current/sso-settings`
- `update(id:_:)`: `PATCH /api/v1/orgs/current/sso-settings/{id}`
- `delete(id:)`: `DELETE /api/v1/orgs/current/sso-settings/{id}`

### `LangSmithContracts1.V1.Orgs.Current.StripeCheckoutSession`

- `create(_:)`: `POST /api/v1/orgs/current/stripe_checkout_session`

### `LangSmithContracts1.V1.Orgs.Current.TracingKeys`

- `list(_:)`: `GET /api/v1/orgs/current/tracing-keys`
- `create(_:)`: `POST /api/v1/orgs/current/tracing-keys`
- `get(apiKeyId:)`: `GET /api/v1/orgs/current/tracing-keys/{apiKeyId}`
- `delete(apiKeyId:)`: `DELETE /api/v1/orgs/current/tracing-keys/{apiKeyId}`

### `LangSmithContracts1.V1.Orgs.Current.User.LoginMethods`

- `list()`: `GET /api/v1/orgs/current/user/login-methods`

### `LangSmithContracts1.V1.Orgs.Deletion`

- `get(organizationId:)`: `GET /api/v1/orgs/{organizationId}/deletion`

### `LangSmithContracts1.V1.Orgs.Members.Basic`

- `update(_:)`: `PATCH /api/v1/orgs/members/basic`

### `LangSmithContracts1.V1.Orgs.Pending`

- `list()`: `GET /api/v1/orgs/pending`
- `delete(organizationId:)`: `DELETE /api/v1/orgs/pending/{organizationId}`
- `claim(organizationId:)`: `POST /api/v1/orgs/pending/{organizationId}/claim`

### `LangSmithContracts1.V1.Orgs.Permissions`

- `list()`: `GET /api/v1/orgs/permissions`

### `LangSmithContracts1.V1.Orgs.TtlSettings`

- `list()`: `GET /api/v1/orgs/ttl-settings`
- `replace(_:)`: `PUT /api/v1/orgs/ttl-settings`

### `LangSmithContracts1.V1.Sessions`

- `dashboard(sessionId:_:)`: `POST /api/v1/sessions/{sessionId}/dashboard`
- `get(sessionId:_:)`: `GET /api/v1/sessions/{sessionId}`
- `update(sessionId:_:)`: `PATCH /api/v1/sessions/{sessionId}`
- `delete(sessionId:)`: `DELETE /api/v1/sessions/{sessionId}`
- `list(_:)`: `GET /api/v1/sessions`
- `create(_:_:)`: `POST /api/v1/sessions`
- `delete(_:)`: `DELETE /api/v1/sessions`

### `LangSmithContracts1.V1.Sessions.Insights`

- `get(sessionId:_:)`: `GET /api/v1/sessions/{sessionId}/insights`
- `create(sessionId:_:)`: `POST /api/v1/sessions/{sessionId}/insights`
- `get(sessionId:jobId:)`: `GET /api/v1/sessions/{sessionId}/insights/{jobId}`
- `update(sessionId:jobId:_:)`: `PATCH /api/v1/sessions/{sessionId}/insights/{jobId}`
- `delete(sessionId:jobId:)`: `DELETE /api/v1/sessions/{sessionId}/insights/{jobId}`

### `LangSmithContracts1.V1.Sessions.Insights.Clusters`

- `get(sessionId:jobId:clusterId:)`: `GET /api/v1/sessions/{sessionId}/insights/{jobId}/clusters/{clusterId}`

### `LangSmithContracts1.V1.Sessions.Insights.Configs`

- `get(sessionId:_:)`: `GET /api/v1/sessions/{sessionId}/insights/configs`
- `create(sessionId:_:)`: `POST /api/v1/sessions/{sessionId}/insights/configs`
- `update(sessionId:configId:_:)`: `PATCH /api/v1/sessions/{sessionId}/insights/configs/{configId}`
- `delete(sessionId:configId:)`: `DELETE /api/v1/sessions/{sessionId}/insights/configs/{configId}`

### `LangSmithContracts1.V1.Sessions.Insights.Configs.Generate`

- `callAsFunction(sessionId:_:)`: `POST /api/v1/sessions/{sessionId}/insights/configs/generate`

### `LangSmithContracts1.V1.Sessions.Insights.Runs`

- `get(sessionId:jobId:_:)`: `GET /api/v1/sessions/{sessionId}/insights/{jobId}/runs`

### `LangSmithContracts1.V1.Sessions.Metadata`

- `get(sessionId:_:)`: `GET /api/v1/sessions/{sessionId}/metadata`

### `LangSmithContracts1.V1.Sessions.Resolutions`

- `get(_:)`: `GET /api/v1/sessions/resolutions`

### `LangSmithContracts1.V1.Sessions.Views`

- `list(sessionId:_:)`: `GET /api/v1/sessions/{sessionId}/views`
- `create(sessionId:_:)`: `POST /api/v1/sessions/{sessionId}/views`
- `get(sessionId:viewId:)`: `GET /api/v1/sessions/{sessionId}/views/{viewId}`
- `update(sessionId:viewId:_:)`: `PATCH /api/v1/sessions/{sessionId}/views/{viewId}`
- `delete(sessionId:viewId:)`: `DELETE /api/v1/sessions/{sessionId}/views/{viewId}`

### `LangSmithContracts1.V1.Sessions.Views.Rename`

- `update(sessionId:viewId:_:)`: `PATCH /api/v1/sessions/{sessionId}/views/{viewId}/rename`

### `LangSmithContracts1.V1.TtlSettings`

- `list()`: `GET /api/v1/ttl-settings`
- `replace(_:)`: `PUT /api/v1/ttl-settings`

### `LangSmithContracts1.V1.Workspaces`

- `list(_:)`: `GET /api/v1/workspaces`
- `create(_:)`: `POST /api/v1/workspaces`
- `get(workspaceId:_:)`: `GET /api/v1/workspaces/{workspaceId}`
- `update(workspaceId:_:)`: `PATCH /api/v1/workspaces/{workspaceId}`
- `delete(workspaceId:)`: `DELETE /api/v1/workspaces/{workspaceId}`

### `LangSmithContracts1.V1.Workspaces.Current.Members`

- `get()`: `GET /api/v1/workspaces/current/members`
- `create(_:)`: `POST /api/v1/workspaces/current/members`
- `update(identityId:_:)`: `PATCH /api/v1/workspaces/current/members/{identityId}`
- `delete(identityId:)`: `DELETE /api/v1/workspaces/current/members/{identityId}`

### `LangSmithContracts1.V1.Workspaces.Current.Members.Active`

- `list(_:)`: `GET /api/v1/workspaces/current/members/active`

### `LangSmithContracts1.V1.Workspaces.Current.Members.Batch`

- `create(_:)`: `POST /api/v1/workspaces/current/members/batch`

### `LangSmithContracts1.V1.Workspaces.Current.Members.Pending`

- `list(_:)`: `GET /api/v1/workspaces/current/members/pending`
- `update(identityId:_:)`: `PATCH /api/v1/workspaces/current/members/{identityId}/pending`
- `delete(identityId:)`: `DELETE /api/v1/workspaces/current/members/{identityId}/pending`

### `LangSmithContracts1.V1.Workspaces.Current.Secrets`

- `list(_:)`: `GET /api/v1/workspaces/current/secrets`
- `create(_:)`: `POST /api/v1/workspaces/current/secrets`
- `replace(key:_:)`: `PUT /api/v1/workspaces/current/secrets/{key}`
- `delete(key:)`: `DELETE /api/v1/workspaces/current/secrets/{key}`

### `LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted`

- `get(_:)`: `GET /api/v1/workspaces/current/secrets/encrypted`

### `LangSmithContracts1.V1.Workspaces.Current.Shared`

- `get(_:)`: `GET /api/v1/workspaces/current/shared`
- `delete(_:)`: `DELETE /api/v1/workspaces/current/shared`

### `LangSmithContracts1.V1.Workspaces.Current.Stats`

- `get(_:)`: `GET /api/v1/workspaces/current/stats`

### `LangSmithContracts1.V1.Workspaces.Current.TagKeys`

- `list()`: `GET /api/v1/workspaces/current/tag-keys`
- `create(_:)`: `POST /api/v1/workspaces/current/tag-keys`
- `get(tagKeyId:)`: `GET /api/v1/workspaces/current/tag-keys/{tagKeyId}`
- `update(tagKeyId:_:)`: `PATCH /api/v1/workspaces/current/tag-keys/{tagKeyId}`
- `delete(tagKeyId:)`: `DELETE /api/v1/workspaces/current/tag-keys/{tagKeyId}`

### `LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues`

- `list(tagKeyId:)`: `GET /api/v1/workspaces/current/tag-keys/{tagKeyId}/tag-values`
- `create(tagKeyId:_:)`: `POST /api/v1/workspaces/current/tag-keys/{tagKeyId}/tag-values`
- `get(tagKeyId:tagValueId:)`: `GET /api/v1/workspaces/current/tag-keys/{tagKeyId}/tag-values/{tagValueId}`
- `update(tagKeyId:tagValueId:_:)`: `PATCH /api/v1/workspaces/current/tag-keys/{tagKeyId}/tag-values/{tagValueId}`
- `delete(tagKeyId:tagValueId:)`: `DELETE /api/v1/workspaces/current/tag-keys/{tagKeyId}/tag-values/{tagValueId}`

### `LangSmithContracts1.V1.Workspaces.Current.Taggings`

- `list(_:)`: `GET /api/v1/workspaces/current/taggings`
- `create(_:)`: `POST /api/v1/workspaces/current/taggings`
- `delete(taggingId:)`: `DELETE /api/v1/workspaces/current/taggings/{taggingId}`

### `LangSmithContracts1.V1.Workspaces.Current.Tags`

- `list(_:)`: `GET /api/v1/workspaces/current/tags`

### `LangSmithContracts1.V1.Workspaces.Current.Tags.Resource`

- `list(_:)`: `GET /api/v1/workspaces/current/tags/resource`

### `LangSmithContracts1.V1.Workspaces.Current.Tags.Resources`

- `create(_:)`: `POST /api/v1/workspaces/current/tags/resources`

### `LangSmithContracts1.V1.Workspaces.Current.UsageLimits`

- `get()`: `GET /api/v1/workspaces/current/usage_limits`

### `LangSmithContracts1.V1.Workspaces.Pending`

- `list()`: `GET /api/v1/workspaces/pending`
- `delete(id:)`: `DELETE /api/v1/workspaces/pending/{id}`
- `claim(workspaceId:)`: `POST /api/v1/workspaces/pending/{workspaceId}/claim`

### `LangSmithContracts2.V1.Ace.Execute`

- `create(_:)`: `POST /api/v1/ace/execute`

### `LangSmithContracts2.V1.AnnotationQueues`

- `list(_:)`: `GET /api/v1/annotation-queues`
- `create(_:)`: `POST /api/v1/annotation-queues`
- `delete(_:)`: `DELETE /api/v1/annotation-queues`
- `get(queueId:)`: `GET /api/v1/annotation-queues/{queueId}`
- `update(queueId:_:)`: `PATCH /api/v1/annotation-queues/{queueId}`
- `delete(queueId:)`: `DELETE /api/v1/annotation-queues/{queueId}`
- `export(queueId:_:)`: `POST /api/v1/annotation-queues/{queueId}/export`

### `LangSmithContracts2.V1.AnnotationQueues.Populate`

- `callAsFunction(_:)`: `POST /api/v1/annotation-queues/populate`

### `LangSmithContracts2.V1.AnnotationQueues.Queues`

- `list(runId:)`: `GET /api/v1/annotation-queues/{runId}/queues`

### `LangSmithContracts2.V1.AnnotationQueues.Run`

- `get(queueId:index:_:)`: `GET /api/v1/annotation-queues/{queueId}/run/{index}`

### `LangSmithContracts2.V1.AnnotationQueues.Runs`

- `list(queueId:_:)`: `GET /api/v1/annotation-queues/{queueId}/runs`
- `create(queueId:_:_:)`: `POST /api/v1/annotation-queues/{queueId}/runs`
- `update(queueId:queueRunId:_:)`: `PATCH /api/v1/annotation-queues/{queueId}/runs/{queueRunId}`
- `deleteQueueRunId(queueId:queueRunId:)`: `DELETE /api/v1/annotation-queues/{queueId}/runs/{queueRunId}`

### `LangSmithContracts2.V1.AnnotationQueues.Runs.ByKey`

- `create(queueId:_:_:)`: `POST /api/v1/annotation-queues/{queueId}/runs/by-key`

### `LangSmithContracts2.V1.AnnotationQueues.Runs.Delete`

- `callAsFunction(queueId:_:)`: `POST /api/v1/annotation-queues/{queueId}/runs/delete`

### `LangSmithContracts2.V1.AnnotationQueues.Runs.Resolve`

- `get(queueId:queueRunId:)`: `GET /api/v1/annotation-queues/{queueId}/runs/resolve/{queueRunId}`

### `LangSmithContracts2.V1.AnnotationQueues.Size`

- `get(queueId:_:)`: `GET /api/v1/annotation-queues/{queueId}/size`

### `LangSmithContracts2.V1.AnnotationQueues.Status`

- `create(annotationQueueRunId:_:)`: `POST /api/v1/annotation-queues/status/{annotationQueueRunId}`

### `LangSmithContracts2.V1.AnnotationQueues.TotalArchived`

- `get(queueId:_:)`: `GET /api/v1/annotation-queues/{queueId}/total_archived`

### `LangSmithContracts2.V1.AnnotationQueues.TotalSize`

- `get(queueId:)`: `GET /api/v1/annotation-queues/{queueId}/total_size`

### `LangSmithContracts2.V1.Datasets`

- `list(_:)`: `GET /api/v1/datasets`
- `create(_:)`: `POST /api/v1/datasets`
- `delete(_:)`: `DELETE /api/v1/datasets`
- `get(datasetId:)`: `GET /api/v1/datasets/{datasetId}`
- `update(datasetId:_:)`: `PATCH /api/v1/datasets/{datasetId}`
- `delete(datasetId:)`: `DELETE /api/v1/datasets/{datasetId}`
- `runs(datasetId:_:_:)`: `POST /api/v1/datasets/{datasetId}/runs`
- `generate(datasetId:_:)`: `POST /api/v1/datasets/{datasetId}/generate`

### `LangSmithContracts2.V1.Datasets.Clone`

- `callAsFunction(_:)`: `POST /api/v1/datasets/clone`

### `LangSmithContracts2.V1.Datasets.Comparative`

- `create(_:)`: `POST /api/v1/datasets/comparative`
- `delete(comparativeExperimentId:)`: `DELETE /api/v1/datasets/comparative/{comparativeExperimentId}`

### `LangSmithContracts2.V1.Datasets.Csv`

- `get(datasetId:_:)`: `GET /api/v1/datasets/{datasetId}/csv`

### `LangSmithContracts2.V1.Datasets.Jsonl`

- `get(datasetId:_:)`: `GET /api/v1/datasets/{datasetId}/jsonl`

### `LangSmithContracts2.V1.Datasets.Openai`

- `get(datasetId:_:)`: `GET /api/v1/datasets/{datasetId}/openai`

### `LangSmithContracts2.V1.Datasets.OpenaiFt`

- `get(datasetId:_:)`: `GET /api/v1/datasets/{datasetId}/openai_ft`

### `LangSmithContracts2.V1.Datasets.Share`

- `get(datasetId:)`: `GET /api/v1/datasets/{datasetId}/share`
- `replace(datasetId:_:)`: `PUT /api/v1/datasets/{datasetId}/share`
- `delete(datasetId:)`: `DELETE /api/v1/datasets/{datasetId}/share`

### `LangSmithContracts2.V1.Datasets.Splits`

- `list(datasetId:_:)`: `GET /api/v1/datasets/{datasetId}/splits`
- `replace(datasetId:_:)`: `PUT /api/v1/datasets/{datasetId}/splits`

### `LangSmithContracts2.V1.Datasets.Stream`

- `get(_:)`: `GET /api/v1/datasets/stream`

### `LangSmithContracts2.V1.Datasets.StudioExperiment`

- `create(_:)`: `POST /api/v1/datasets/studio_experiment`

### `LangSmithContracts2.V1.Datasets.Tags`

- `replace(datasetId:_:)`: `PUT /api/v1/datasets/{datasetId}/tags`

### `LangSmithContracts2.V1.Datasets.Upload`

- `callAsFunction(_:)`: `POST /api/v1/datasets/upload`

### `LangSmithContracts2.V1.Datasets.UploadExperiment`

- `callAsFunction(_:)`: `POST /api/v1/datasets/upload-experiment`

### `LangSmithContracts2.V1.Datasets.Version`

- `get(datasetId:_:)`: `GET /api/v1/datasets/{datasetId}/version`

### `LangSmithContracts2.V1.Datasets.Versions`

- `list(datasetId:_:)`: `GET /api/v1/datasets/{datasetId}/versions`

### `LangSmithContracts2.V1.Datasets.Versions.Diff`

- `get(datasetId:_:)`: `GET /api/v1/datasets/{datasetId}/versions/diff`

### `LangSmithContracts2.V1.Examples`

- `get(exampleId:_:)`: `GET /api/v1/examples/{exampleId}`
- `update(exampleId:_:)`: `PATCH /api/v1/examples/{exampleId}`
- `delete(exampleId:)`: `DELETE /api/v1/examples/{exampleId}`
- `list(_:)`: `GET /api/v1/examples`
- `create(_:)`: `POST /api/v1/examples`
- `delete(_:)`: `DELETE /api/v1/examples`

### `LangSmithContracts2.V1.Examples.Bulk`

- `create(_:)`: `POST /api/v1/examples/bulk`
- `update(_:)`: `PATCH /api/v1/examples/bulk`

### `LangSmithContracts2.V1.Examples.Count`

- `get(_:)`: `GET /api/v1/examples/count`

### `LangSmithContracts2.V1.Examples.Upload`

- `create(datasetId:_:)`: `POST /api/v1/examples/upload/{datasetId}`

### `LangSmithContracts2.V1.Examples.Validate`

- `callAsFunction()`: `POST /api/v1/examples/validate`

### `LangSmithContracts2.V1.Examples.Validate.Bulk`

- `create()`: `POST /api/v1/examples/validate/bulk`

### `LangSmithContracts2.V1.Feedback`

- `get(feedbackId:_:)`: `GET /api/v1/feedback/{feedbackId}`
- `update(feedbackId:_:)`: `PATCH /api/v1/feedback/{feedbackId}`
- `delete(feedbackId:)`: `DELETE /api/v1/feedback/{feedbackId}`
- `list(_:)`: `GET /api/v1/feedback`
- `create(_:)`: `POST /api/v1/feedback`

### `LangSmithContracts2.V1.Feedback.Formulas`

- `list(_:)`: `GET /api/v1/feedback/formulas`
- `create(_:)`: `POST /api/v1/feedback/formulas`
- `get(feedbackFormulaId:)`: `GET /api/v1/feedback/formulas/{feedbackFormulaId}`
- `replace(feedbackFormulaId:_:)`: `PUT /api/v1/feedback/formulas/{feedbackFormulaId}`
- `delete(feedbackFormulaId:)`: `DELETE /api/v1/feedback/formulas/{feedbackFormulaId}`

### `LangSmithContracts2.V1.Feedback.Tokens`

- `list(_:)`: `GET /api/v1/feedback/tokens`
- `create(_:)`: `POST /api/v1/feedback/tokens`
- `get(token:_:)`: `GET /api/v1/feedback/tokens/{token}`
- `create(token:_:)`: `POST /api/v1/feedback/tokens/{token}`

### `LangSmithContracts2.V1.Public.Datasets`

- `get(shareToken:_:)`: `GET /api/v1/public/{shareToken}/datasets`

### `LangSmithContracts2.V1.Public.Datasets.Comparative`

- `list(shareToken:_:)`: `GET /api/v1/public/{shareToken}/datasets/comparative`

### `LangSmithContracts2.V1.Public.Datasets.Feedback`

- `list(shareToken:_:)`: `GET /api/v1/public/{shareToken}/datasets/feedback`

### `LangSmithContracts2.V1.Public.Datasets.Runs`

- `get(shareToken:runId:_:)`: `GET /api/v1/public/{shareToken}/datasets/runs/{runId}`

### `LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery`

- `callAsFunction(shareToken:_:)`: `POST /api/v1/public/{shareToken}/datasets/runs/generate-query`

### `LangSmithContracts2.V1.Public.Datasets.Runs.Query`

- `callAsFunction(shareToken:_:)`: `POST /api/v1/public/{shareToken}/datasets/runs/query`

### `LangSmithContracts2.V1.Public.Datasets.Runs.Stats`

- `callAsFunction(shareToken:_:)`: `POST /api/v1/public/{shareToken}/datasets/runs/stats`

### `LangSmithContracts2.V1.Public.Datasets.Sessions`

- `list(shareToken:_:)`: `GET /api/v1/public/{shareToken}/datasets/sessions`

### `LangSmithContracts2.V1.Public.Datasets.SessionsBulk`

- `list(_:)`: `GET /api/v1/public/datasets/sessions-bulk`

### `LangSmithContracts2.V1.Public.Examples`

- `list(shareToken:_:)`: `GET /api/v1/public/{shareToken}/examples`

### `LangSmithContracts2.V1.Public.Examples.Count`

- `get(shareToken:_:)`: `GET /api/v1/public/{shareToken}/examples/count`

### `LangSmithContracts2.V1.Public.Feedbacks`

- `list(shareToken:_:)`: `GET /api/v1/public/{shareToken}/feedbacks`

### `LangSmithContracts2.V1.Public.Run`

- `get(shareToken:_:)`: `GET /api/v1/public/{shareToken}/run`
- `get(shareToken:id:_:)`: `GET /api/v1/public/{shareToken}/run/{id}`

### `LangSmithContracts2.V1.Public.Runs.Query`

- `callAsFunction(shareToken:_:)`: `POST /api/v1/public/{shareToken}/runs/query`

### `LangSmithContracts2.V1.Public.Schemas.MessageJson`

- `get(version:)`: `GET /api/v1/public/schemas/{version}/message.json`

### `LangSmithContracts2.V1.Public.Schemas.TooldefJson`

- `get(version:)`: `GET /api/v1/public/schemas/{version}/tooldef.json`

### `LangSmithContracts2.V1.Runs`

- `get(runId:_:)`: `GET /api/v1/runs/{runId}`
- `update(runId:_:)`: `PATCH /api/v1/runs/{runId}`
- `create(_:)`: `POST /api/v1/runs`

### `LangSmithContracts2.V1.Runs.Batch`

- `create(_:)`: `POST /api/v1/runs/batch`

### `LangSmithContracts2.V1.Runs.Delete`

- `callAsFunction(_:)`: `POST /api/v1/runs/delete`

### `LangSmithContracts2.V1.Runs.Delete.Traces`

- `create(_:)`: `POST /api/v1/runs/delete/traces`

### `LangSmithContracts2.V1.Runs.Experiments`

- `evaluate(experimentId:_:)`: `POST /api/v1/runs/experiments/{experimentId}/evaluate`

### `LangSmithContracts2.V1.Runs.GenerateQuery`

- `callAsFunction(_:)`: `POST /api/v1/runs/generate-query`

### `LangSmithContracts2.V1.Runs.Group`

- `create(_:)`: `POST /api/v1/runs/group`

### `LangSmithContracts2.V1.Runs.Group.Stats`

- `callAsFunction(_:)`: `POST /api/v1/runs/group/stats`

### `LangSmithContracts2.V1.Runs.Multipart`

- `create(_:)`: `POST /api/v1/runs/multipart`

### `LangSmithContracts2.V1.Runs.Query`

- `callAsFunction(_:)`: `POST /api/v1/runs/query`

### `LangSmithContracts2.V1.Runs.Query.Validate`

- `callAsFunction(_:)`: `POST /api/v1/runs/query/validate`

### `LangSmithContracts2.V1.Runs.Rules`

- `list(_:)`: `GET /api/v1/runs/rules`
- `create(_:)`: `POST /api/v1/runs/rules`
- `update(ruleId:_:)`: `PATCH /api/v1/runs/rules/{ruleId}`
- `delete(ruleId:)`: `DELETE /api/v1/runs/rules/{ruleId}`
- `triggerRuleId(ruleId:)`: `POST /api/v1/runs/rules/{ruleId}/trigger`

### `LangSmithContracts2.V1.Runs.Rules.DecisionModels`

- `create(_:)`: `POST /api/v1/runs/rules/decision-models`

### `LangSmithContracts2.V1.Runs.Rules.LastApplied`

- `get(ruleId:_:)`: `GET /api/v1/runs/rules/{ruleId}/last_applied`

### `LangSmithContracts2.V1.Runs.Rules.Logs`

- `list(ruleId:_:)`: `GET /api/v1/runs/rules/{ruleId}/logs`

### `LangSmithContracts2.V1.Runs.Rules.Logs.V2`

- `list(ruleId:_:)`: `GET /api/v1/runs/rules/{ruleId}/logs/v2`

### `LangSmithContracts2.V1.Runs.Rules.TrajectoryModels`

- `create(_:)`: `POST /api/v1/runs/rules/trajectory-models`

### `LangSmithContracts2.V1.Runs.Rules.Trigger`

- `callAsFunction(_:)`: `POST /api/v1/runs/rules/trigger`

### `LangSmithContracts2.V1.Runs.Rules.Validate`

- `callAsFunction(_:)`: `POST /api/v1/runs/rules/validate`

### `LangSmithContracts2.V1.Runs.Share`

- `get(runId:)`: `GET /api/v1/runs/{runId}/share`
- `replace(runId:)`: `PUT /api/v1/runs/{runId}/share`
- `delete(runId:)`: `DELETE /api/v1/runs/{runId}/share`

### `LangSmithContracts2.V1.Runs.Stats`

- `callAsFunction(_:)`: `POST /api/v1/runs/stats`

### `LangSmithContracts2.V1.Runs.Threads`

- `get(threadId:_:)`: `GET /api/v1/runs/threads/{threadId}`

### `LangSmithContracts3.V1.Agents`

- `list(_:)`: `GET /api/v1/agents`
- `create(_:)`: `POST /api/v1/agents`
- `get(agentId:_:)`: `GET /api/v1/agents/{agentId}`
- `update(agentId:_:)`: `PATCH /api/v1/agents/{agentId}`
- `delete(agentId:)`: `DELETE /api/v1/agents/{agentId}`

### `LangSmithContracts3.V1.ApiKey`

- `list()`: `GET /api/v1/api-key`
- `create(_:)`: `POST /api/v1/api-key`
- `delete(apiKeyId:)`: `DELETE /api/v1/api-key/{apiKeyId}`

### `LangSmithContracts3.V1.ApiKey.Current`

- `list()`: `GET /api/v1/api-key/current`
- `create(_:)`: `POST /api/v1/api-key/current`
- `delete(patId:)`: `DELETE /api/v1/api-key/current/{patId}`

### `LangSmithContracts3.V1.BulkExports`

- `list(_:)`: `GET /api/v1/bulk-exports`
- `create(_:)`: `POST /api/v1/bulk-exports`
- `get(bulkExportId:)`: `GET /api/v1/bulk-exports/{bulkExportId}`
- `update(bulkExportId:_:)`: `PATCH /api/v1/bulk-exports/{bulkExportId}`

### `LangSmithContracts3.V1.BulkExports.Destinations`

- `list()`: `GET /api/v1/bulk-exports/destinations`
- `create(_:)`: `POST /api/v1/bulk-exports/destinations`
- `get(destinationId:)`: `GET /api/v1/bulk-exports/destinations/{destinationId}`
- `update(destinationId:_:)`: `PATCH /api/v1/bulk-exports/destinations/{destinationId}`
- `delete(destinationId:)`: `DELETE /api/v1/bulk-exports/destinations/{destinationId}`

### `LangSmithContracts3.V1.BulkExports.Runs`

- `list(_:)`: `GET /api/v1/bulk-exports/runs`
- `list(bulkExportId:_:)`: `GET /api/v1/bulk-exports/{bulkExportId}/runs`
- `get(bulkExportId:runId:)`: `GET /api/v1/bulk-exports/{bulkExportId}/runs/{runId}`

### `LangSmithContracts3.V1.Charts`

- `createCharts(_:)`: `POST /api/v1/charts`
- `get(chartId:_:_:)`: `POST /api/v1/charts/{chartId}`
- `update(chartId:_:_:)`: `PATCH /api/v1/charts/{chartId}`
- `delete(chartId:_:)`: `DELETE /api/v1/charts/{chartId}`

### `LangSmithContracts3.V1.Charts.Create`

- `create(_:_:)`: `POST /api/v1/charts/create`

### `LangSmithContracts3.V1.Charts.Preview`

- `callAsFunction(_:)`: `POST /api/v1/charts/preview`

### `LangSmithContracts3.V1.Charts.Section`

- `list(_:)`: `GET /api/v1/charts/section`
- `create(_:_:)`: `POST /api/v1/charts/section`
- `get(sectionId:_:_:)`: `POST /api/v1/charts/section/{sectionId}`
- `update(sectionId:_:_:)`: `PATCH /api/v1/charts/section/{sectionId}`
- `delete(sectionId:_:)`: `DELETE /api/v1/charts/section/{sectionId}`

### `LangSmithContracts3.V1.Charts.Section.Clone`

- `callAsFunction(_:_:)`: `POST /api/v1/charts/section/clone`

### `LangSmithContracts3.V1.Comments`

- `list(owner:repo:_:)`: `GET /api/v1/comments/{owner}/{repo}`
- `create(owner:repo:_:)`: `POST /api/v1/comments/{owner}/{repo}`
- `list(owner:repo:parentCommentId:_:)`: `GET /api/v1/comments/{owner}/{repo}/{parentCommentId}`
- `create(owner:repo:parentCommentId:_:)`: `POST /api/v1/comments/{owner}/{repo}/{parentCommentId}`

### `LangSmithContracts3.V1.Comments.Like`

- `callAsFunction(owner:repo:parentCommentId:)`: `POST /api/v1/comments/{owner}/{repo}/{parentCommentId}/like`
- `delete(owner:repo:parentCommentId:)`: `DELETE /api/v1/comments/{owner}/{repo}/{parentCommentId}/like`

### `LangSmithContracts3.V1.Commits`

- `list(owner:repo:_:)`: `GET /api/v1/commits/{owner}/{repo}`
- `create(owner:repo:_:)`: `POST /api/v1/commits/{owner}/{repo}`
- `get(owner:repo:commit:_:)`: `GET /api/v1/commits/{owner}/{repo}/{commit}`

### `LangSmithContracts3.V1.FeedbackConfigs`

- `list(_:)`: `GET /api/v1/feedback-configs`
- `create(_:)`: `POST /api/v1/feedback-configs`
- `update(_:)`: `PATCH /api/v1/feedback-configs`
- `delete(_:)`: `DELETE /api/v1/feedback-configs`

### `LangSmithContracts3.V1.Hub.Environments`

- `get()`: `GET /api/v1/hub/environments`
- `create(_:)`: `POST /api/v1/hub/environments`
- `update(id:_:)`: `PATCH /api/v1/hub/environments/{id}`
- `delete(id:)`: `DELETE /api/v1/hub/environments/{id}`

### `LangSmithContracts3.V1.Likes`

- `create(owner:repo:_:)`: `POST /api/v1/likes/{owner}/{repo}`

### `LangSmithContracts3.V1.Login`

- `callAsFunction()`: `POST /api/v1/login`

### `LangSmithContracts3.V1.Mcp.Proxy`

- `get(_:)`: `GET /api/v1/mcp/proxy`
- `callAsFunction(_:)`: `POST /api/v1/mcp/proxy`

### `LangSmithContracts3.V1.Mcp.Tools`

- `get(_:)`: `GET /api/v1/mcp/tools`
- `delete(_:)`: `DELETE /api/v1/mcp/tools`

### `LangSmithContracts3.V1.Me.LsUserId`

- `get()`: `GET /api/v1/me/ls_user_id`

### `LangSmithContracts3.V1.ModelPriceMap`

- `list(_:)`: `GET /api/v1/model-price-map`
- `create(_:)`: `POST /api/v1/model-price-map`
- `get(id:)`: `GET /api/v1/model-price-map/{id}`
- `replace(id:_:)`: `PUT /api/v1/model-price-map/{id}`
- `delete(id:)`: `DELETE /api/v1/model-price-map/{id}`

### `LangSmithContracts3.V1.OrgCharts`

- `createOrgCharts()`: `POST /api/v1/org-charts`
- `get(chartId:)`: `POST /api/v1/org-charts/{chartId}`
- `update(chartId:)`: `PATCH /api/v1/org-charts/{chartId}`
- `delete(chartId:)`: `DELETE /api/v1/org-charts/{chartId}`

### `LangSmithContracts3.V1.OrgCharts.Create`

- `create()`: `POST /api/v1/org-charts/create`

### `LangSmithContracts3.V1.OrgCharts.Preview`

- `callAsFunction()`: `POST /api/v1/org-charts/preview`

### `LangSmithContracts3.V1.OrgCharts.Section`

- `get()`: `GET /api/v1/org-charts/section`
- `create()`: `POST /api/v1/org-charts/section`
- `get(sectionId:)`: `POST /api/v1/org-charts/section/{sectionId}`
- `update(sectionId:)`: `PATCH /api/v1/org-charts/section/{sectionId}`
- `delete(sectionId:)`: `DELETE /api/v1/org-charts/section/{sectionId}`

### `LangSmithContracts3.V1.PlaygroundSettings`

- `list(_:)`: `GET /api/v1/playground-settings`
- `create(_:)`: `POST /api/v1/playground-settings`
- `get(playgroundSettingsId:)`: `GET /api/v1/playground-settings/{playgroundSettingsId}`
- `update(playgroundSettingsId:_:)`: `PATCH /api/v1/playground-settings/{playgroundSettingsId}`
- `delete(playgroundSettingsId:)`: `DELETE /api/v1/playground-settings/{playgroundSettingsId}`

### `LangSmithContracts3.V1.PromptWebhooks`

- `list()`: `GET /api/v1/prompt-webhooks`
- `create(_:)`: `POST /api/v1/prompt-webhooks`
- `get(webhookId:)`: `GET /api/v1/prompt-webhooks/{webhookId}`
- `update(webhookId:_:)`: `PATCH /api/v1/prompt-webhooks/{webhookId}`
- `delete(webhookId:)`: `DELETE /api/v1/prompt-webhooks/{webhookId}`

### `LangSmithContracts3.V1.PromptWebhooks.Test`

- `callAsFunction(_:)`: `POST /api/v1/prompt-webhooks/test`

### `LangSmithContracts3.V1.Prompts.InvokePrompt`

- `callAsFunction(_:)`: `POST /api/v1/prompts/invoke_prompt`

### `LangSmithContracts3.V1.Repos`

- `list(_:)`: `GET /api/v1/repos`
- `create(_:)`: `POST /api/v1/repos`
- `delete(_:)`: `DELETE /api/v1/repos`
- `get(owner:repo:)`: `GET /api/v1/repos/{owner}/{repo}`
- `update(owner:repo:_:)`: `PATCH /api/v1/repos/{owner}/{repo}`
- `delete(owner:repo:)`: `DELETE /api/v1/repos/{owner}/{repo}`
- `fork(owner:repo:_:)`: `POST /api/v1/repos/{owner}/{repo}/fork`

### `LangSmithContracts3.V1.Repos.OptimizationJobs`

- `list(owner:repo:)`: `GET /api/v1/repos/{owner}/{repo}/optimization-jobs`
- `create(owner:repo:_:)`: `POST /api/v1/repos/{owner}/{repo}/optimization-jobs`
- `get(owner:repo:jobId:)`: `GET /api/v1/repos/{owner}/{repo}/optimization-jobs/{jobId}`
- `update(owner:repo:jobId:_:)`: `PATCH /api/v1/repos/{owner}/{repo}/optimization-jobs/{jobId}`
- `delete(owner:repo:jobId:)`: `DELETE /api/v1/repos/{owner}/{repo}/optimization-jobs/{jobId}`

### `LangSmithContracts3.V1.Repos.OptimizationJobs.Logs`

- `list(owner:repo:jobId:)`: `GET /api/v1/repos/{owner}/{repo}/optimization-jobs/{jobId}/logs`
- `create(owner:repo:jobId:_:)`: `POST /api/v1/repos/{owner}/{repo}/optimization-jobs/{jobId}/logs`
- `get(owner:repo:jobId:logId:)`: `GET /api/v1/repos/{owner}/{repo}/optimization-jobs/{jobId}/logs/{logId}`
- `delete(owner:repo:jobId:logId:)`: `DELETE /api/v1/repos/{owner}/{repo}/optimization-jobs/{jobId}/logs/{logId}`

### `LangSmithContracts3.V1.Repos.OptimizeJob`

- `callAsFunction(_:)`: `POST /api/v1/repos/optimize-job`

### `LangSmithContracts3.V1.Repos.Owners`

- `get(owner:repo:)`: `GET /api/v1/repos/{owner}/{repo}/owners`
- `create(owner:repo:_:)`: `POST /api/v1/repos/{owner}/{repo}/owners`
- `delete(owner:repo:_:)`: `DELETE /api/v1/repos/{owner}/{repo}/owners`

### `LangSmithContracts3.V1.Repos.Tags`

- `get(_:)`: `GET /api/v1/repos/tags`
- `list(owner:repo:)`: `GET /api/v1/repos/{owner}/{repo}/tags`
- `create(owner:repo:_:)`: `POST /api/v1/repos/{owner}/{repo}/tags`
- `get(owner:repo:tagName:)`: `GET /api/v1/repos/{owner}/{repo}/tags/{tagName}`
- `update(owner:repo:tagName:_:)`: `PATCH /api/v1/repos/{owner}/{repo}/tags/{tagName}`
- `delete(owner:repo:tagName:)`: `DELETE /api/v1/repos/{owner}/{repo}/tags/{tagName}`

### `LangSmithContracts3.V1.ServiceAccounts`

- `list()`: `GET /api/v1/service-accounts`
- `create(_:)`: `POST /api/v1/service-accounts`
- `get(serviceAccountId:)`: `GET /api/v1/service-accounts/{serviceAccountId}`
- `update(serviceAccountId:_:)`: `PATCH /api/v1/service-accounts/{serviceAccountId}`
- `delete(serviceAccountId:)`: `DELETE /api/v1/service-accounts/{serviceAccountId}`
- `apiKeys(serviceAccountId:_:)`: `POST /api/v1/service-accounts/{serviceAccountId}/api-keys`

### `LangSmithContracts3.V1.ServiceAccounts.FederationRules`

- `list(serviceAccountId:_:)`: `GET /api/v1/service-accounts/{serviceAccountId}/federation-rules`
- `create(serviceAccountId:_:)`: `POST /api/v1/service-accounts/{serviceAccountId}/federation-rules`
- `get(serviceAccountId:ruleId:)`: `GET /api/v1/service-accounts/{serviceAccountId}/federation-rules/{ruleId}`
- `update(serviceAccountId:ruleId:_:)`: `PATCH /api/v1/service-accounts/{serviceAccountId}/federation-rules/{ruleId}`
- `delete(serviceAccountId:ruleId:)`: `DELETE /api/v1/service-accounts/{serviceAccountId}/federation-rules/{ruleId}`

### `LangSmithContracts3.V1.Settings`

- `get()`: `GET /api/v1/settings`

### `LangSmithContracts3.V1.Settings.Handle`

- `create(_:)`: `POST /api/v1/settings/handle`

### `LangSmithContracts3.V1.Sso.EmailLookup`

- `callAsFunction(_:)`: `POST /api/v1/sso/email-lookup`

### `LangSmithContracts3.V1.Sso.EmailVerification.Confirm`

- `callAsFunction(_:)`: `POST /api/v1/sso/email-verification/confirm`

### `LangSmithContracts3.V1.Sso.EmailVerification.Send`

- `callAsFunction(_:)`: `POST /api/v1/sso/email-verification/send`

### `LangSmithContracts3.V1.Sso.EmailVerification.Status`

- `callAsFunction(_:)`: `POST /api/v1/sso/email-verification/status`

### `LangSmithContracts3.V1.Sso.Settings`

- `list(ssoLoginSlug:)`: `GET /api/v1/sso/settings/{ssoLoginSlug}`

### `LangSmithContracts3.V1.Tenants`

- `list(_:)`: `GET /api/v1/tenants`
- `create(_:)`: `POST /api/v1/tenants`

### `LangSmithContracts3.V1.UsageLimits`

- `list()`: `GET /api/v1/usage-limits`
- `replace(_:)`: `PUT /api/v1/usage-limits`
- `delete(usageLimitId:)`: `DELETE /api/v1/usage-limits/{usageLimitId}`

### `LangSmithContracts3.V1.UsageLimits.Org`

- `list()`: `GET /api/v1/usage-limits/org`

### `LangSmithContracts3.V1.UsageLimits.Org.Default`

- `get()`: `GET /api/v1/usage-limits/org/default`
- `replace(_:)`: `PUT /api/v1/usage-limits/org/default`
- `delete()`: `DELETE /api/v1/usage-limits/org/default`

### `LangSmithContracts4.V1.AgentBuilder.Integrations`

- `get()`: `GET /v1/agent-builder/integrations`
- `replace(_:)`: `PUT /v1/agent-builder/integrations`

### `LangSmithContracts4.V1.Fleet.Agents`

- `list(_:)`: `GET /v1/fleet/agents`
- `get(agentId:_:)`: `GET /v1/fleet/agents/{agentId}`

### `LangSmithContracts4.V1.Fleet.Orgs`

- `list(_:)`: `GET /v1/fleet/orgs`

### `LangSmithContracts4.V1.Fleet.Orgs.Tenants`

- `list(orgId:_:)`: `GET /v1/fleet/orgs/{orgId}/tenants`

### `LangSmithContracts4.V1.Fleet.Secrets`

- `list(_:)`: `GET /v1/fleet/secrets`
- `create(_:)`: `POST /v1/fleet/secrets`
- `replace(name:_:)`: `PUT /v1/fleet/secrets/{name}`
- `delete(name:)`: `DELETE /v1/fleet/secrets/{name}`

### `LangSmithContracts4.V1.Fleet.Tenants.Users`

- `get(tenantId:id:)`: `GET /v1/fleet/tenants/{tenantId}/users/{id}`

### `LangSmithContracts4.V1.Fleet.Threads`

- `list(_:)`: `GET /v1/fleet/threads`
- `create(_:)`: `POST /v1/fleet/threads`
- `get(threadId:_:)`: `GET /v1/fleet/threads/{threadId}`
- `update(threadId:_:)`: `PATCH /v1/fleet/threads/{threadId}`
- `sandboxActivation(threadId:)`: `POST /v1/fleet/threads/{threadId}/sandbox-activation`

### `LangSmithContracts4.V1.Fleet.Usage.Agents`

- `list(_:)`: `GET /v1/fleet/usage/agents`

### `LangSmithContracts4.V1.Fleet.Usage.Users`

- `list(_:)`: `GET /v1/fleet/usage/users`

### `LangSmithContracts4.V1.Fleet.Users`

- `list(_:)`: `GET /v1/fleet/users`

### `LangSmithContracts4.V1.Fleet.Users.Current`

- `get()`: `GET /v1/fleet/users/current`

### `LangSmithContracts4.V1.Platform.Alerts`

- `get(_:)`: `GET /api/v1/platform/alerts`
- `create(sessionId:_:)`: `POST /api/v1/platform/alerts/{sessionId}`
- `test(sessionId:_:)`: `POST /api/v1/platform/alerts/{sessionId}/test`
- `get(sessionId:alertRuleId:)`: `GET /api/v1/platform/alerts/{sessionId}/{alertRuleId}`
- `update(sessionId:alertRuleId:_:)`: `PATCH /api/v1/platform/alerts/{sessionId}/{alertRuleId}`
- `delete(sessionId:alertRuleId:)`: `DELETE /api/v1/platform/alerts/{sessionId}/{alertRuleId}`

### `LangSmithContracts4.V1.Platform.AnnotationQueues.Items`

- `status(queueItemId:_:)`: `POST /api/v1/platform/annotation-queues/items/{queueItemId}/status`
- `list(queueId:_:)`: `GET /api/v1/platform/annotation-queues/{queueId}/items`
- `create(queueId:_:_:)`: `POST /api/v1/platform/annotation-queues/{queueId}/items`
- `update(queueId:itemId:_:)`: `PATCH /api/v1/platform/annotation-queues/{queueId}/items/{itemId}`

### `LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Count`

- `get(queueId:_:)`: `GET /api/v1/platform/annotation-queues/{queueId}/items/count`

### `LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Delete`

- `callAsFunction(queueId:_:)`: `POST /api/v1/platform/annotation-queues/{queueId}/items/delete`

### `LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Finals`

- `replace(queueId:itemId:key:_:)`: `PUT /api/v1/platform/annotation-queues/{queueId}/items/{itemId}/finals/{key}`
- `delete(queueId:itemId:key:)`: `DELETE /api/v1/platform/annotation-queues/{queueId}/items/{itemId}/finals/{key}`

### `LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Placement`

- `get(queueId:itemId:)`: `GET /api/v1/platform/annotation-queues/{queueId}/items/{itemId}/placement`

### `LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews`

- `get(queueId:itemId:)`: `GET /api/v1/platform/annotation-queues/{queueId}/items/{itemId}/reviews`
- `replace(queueId:itemId:key:_:)`: `PUT /api/v1/platform/annotation-queues/{queueId}/items/{itemId}/reviews/{key}`

### `LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers`

- `list(queueId:_:)`: `GET /api/v1/platform/annotation-queues/{queueId}/reviewers`
- `create(queueId:_:)`: `POST /api/v1/platform/annotation-queues/{queueId}/reviewers`
- `delete(queueId:identityId:)`: `DELETE /api/v1/platform/annotation-queues/{queueId}/reviewers/{identityId}`

### `LangSmithContracts4.V1.Platform.Datasets.Examples`

- `create(datasetId:_:)`: `POST /api/v1/platform/datasets/{datasetId}/examples`
- `update(datasetId:_:)`: `PATCH /api/v1/platform/datasets/{datasetId}/examples`
- `deleteExampleId(datasetId:exampleId:)`: `DELETE /api/v1/platform/datasets/{datasetId}/examples/{exampleId}`

### `LangSmithContracts4.V1.Platform.Datasets.Examples.Delete`

- `callAsFunction(_:)`: `POST /api/v1/platform/datasets/examples/delete`

### `LangSmithContracts4.V1.Platform.Datasets.Examples.Metadata`

- `update(datasetId:_:)`: `PATCH /api/v1/platform/datasets/{datasetId}/examples/metadata`

### `LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides`

- `list(datasetId:)`: `GET /api/v1/platform/datasets/{datasetId}/experiment-view-overrides`
- `create(datasetId:_:)`: `POST /api/v1/platform/datasets/{datasetId}/experiment-view-overrides`
- `get(datasetId:id:)`: `GET /api/v1/platform/datasets/{datasetId}/experiment-view-overrides/{id}`
- `update(datasetId:id:_:)`: `PATCH /api/v1/platform/datasets/{datasetId}/experiment-view-overrides/{id}`
- `delete(datasetId:id:)`: `DELETE /api/v1/platform/datasets/{datasetId}/experiment-view-overrides/{id}`

### `LangSmithContracts4.V1.Platform.Evaluators`

- `list(_:)`: `GET /api/v1/platform/evaluators`
- `create(_:)`: `POST /api/v1/platform/evaluators`
- `delete(_:)`: `DELETE /api/v1/platform/evaluators`
- `get(evaluatorId:)`: `GET /api/v1/platform/evaluators/{evaluatorId}`
- `update(evaluatorId:_:)`: `PATCH /api/v1/platform/evaluators/{evaluatorId}`
- `delete(evaluatorId:_:)`: `DELETE /api/v1/platform/evaluators/{evaluatorId}`

### `LangSmithContracts4.V1.Platform.Evaluators.Spend`

- `get(_:)`: `GET /api/v1/platform/evaluators/spend`

### `LangSmithContracts4.V1.Platform.Features`

- `list()`: `GET /api/v1/platform/features`

### `LangSmithContracts4.V1.Platform.Features.DefaultModel`

- `replace(feature:_:)`: `PUT /api/v1/platform/features/{feature}/default-model`
- `delete(feature:)`: `DELETE /api/v1/platform/features/{feature}/default-model`

### `LangSmithContracts4.V1.Platform.Features.DisabledModels`

- `replace(feature:_:)`: `PUT /api/v1/platform/features/{feature}/disabled-models`
- `delete(feature:model:)`: `DELETE /api/v1/platform/features/{feature}/disabled-models/{model}`

### `LangSmithContracts4.V1.Platform.GatewayPolicies`

- `list(_:)`: `GET /api/v1/platform/gateway-policies`
- `create(_:)`: `POST /api/v1/platform/gateway-policies`
- `get(id:)`: `GET /api/v1/platform/gateway-policies/{id}`
- `update(id:_:)`: `PATCH /api/v1/platform/gateway-policies/{id}`
- `delete(id:)`: `DELETE /api/v1/platform/gateway-policies/{id}`

### `LangSmithContracts4.V1.Platform.GatewayPolicies.Search`

- `callAsFunction(_:)`: `POST /api/v1/platform/gateway-policies/search`

### `LangSmithContracts4.V1.Platform.Hub.Repos.Directories`

- `get(owner:repo:_:)`: `GET /api/v1/platform/hub/repos/{owner}/{repo}/directories`
- `delete(owner:repo:_:)`: `DELETE /api/v1/platform/hub/repos/{owner}/{repo}/directories`

### `LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits`

- `create(owner:repo:_:)`: `POST /api/v1/platform/hub/repos/{owner}/{repo}/directories/commits`

### `LangSmithContracts4.V1.Platform.Hub.Repos.Files`

- `get(owner:repo:commit:filePath:)`: `GET /api/v1/platform/hub/repos/{owner}/{repo}/files/{commit}/{filePath}`
- `replace(owner:repo:commit:filePath:_:)`: `PUT /api/v1/platform/hub/repos/{owner}/{repo}/files/{commit}/{filePath}`

### `LangSmithContracts4.V1.Platform.Issues`

- `list(_:)`: `GET /api/v1/platform/issues`
- `get(id:_:)`: `GET /api/v1/platform/issues/{id}`
- `views(id:)`: `POST /api/v1/platform/issues/{id}/views`

### `LangSmithContracts4.V1.Platform.IssuesAgent`

- `list()`: `GET /api/v1/platform/issues-agent`

### `LangSmithContracts4.V1.Platform.McpVendors`

- `get()`: `GET /api/v1/platform/mcp-vendors`
- `get(vendorSlug:)`: `GET /api/v1/platform/mcp-vendors/{vendorSlug}`

### `LangSmithContracts4.V1.Platform.McpVendors.Account`

- `get(vendorSlug:)`: `GET /api/v1/platform/mcp-vendors/{vendorSlug}/account`

### `LangSmithContracts4.V1.Platform.McpVendors.McpServers`

- `list(vendorSlug:_:)`: `GET /api/v1/platform/mcp-vendors/{vendorSlug}/mcp-servers`

### `LangSmithContracts4.V1.Platform.McpVendors.Settings`

- `get(vendorSlug:)`: `GET /api/v1/platform/mcp-vendors/{vendorSlug}/settings`
- `create(vendorSlug:_:)`: `POST /api/v1/platform/mcp-vendors/{vendorSlug}/settings`
- `replace(vendorSlug:_:)`: `PUT /api/v1/platform/mcp-vendors/{vendorSlug}/settings`
- `delete(vendorSlug:)`: `DELETE /api/v1/platform/mcp-vendors/{vendorSlug}/settings`

### `LangSmithContracts4.V1.Platform.McpVendors.Tools`

- `list(vendorSlug:_:)`: `GET /api/v1/platform/mcp-vendors/{vendorSlug}/tools`

### `LangSmithContracts4.V1.Platform.Oauth.AuthorizedApps`

- `list()`: `GET /api/v1/platform/oauth/authorized-apps`
- `delete(clientId:)`: `DELETE /api/v1/platform/oauth/authorized-apps/{clientId}`

### `LangSmithContracts4.V1.Platform.Oauth.Clients`

- `get()`: `GET /api/v1/platform/oauth/clients`
- `create(_:)`: `POST /api/v1/platform/oauth/clients`
- `get(id:)`: `GET /api/v1/platform/oauth/clients/{id}`
- `update(id:_:)`: `PATCH /api/v1/platform/oauth/clients/{id}`
- `delete(id:)`: `DELETE /api/v1/platform/oauth/clients/{id}`
- `rotateSecret(id:)`: `POST /api/v1/platform/oauth/clients/{id}/rotate-secret`

### `LangSmithContracts4.V1.Platform.Ops.Backfills.Restart`

- `callAsFunction(_:)`: `POST /api/v1/platform/ops/backfills/restart`

### `LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies`

- `get()`: `GET /api/v1/platform/orgs/current/access-policies`
- `create(_:)`: `POST /api/v1/platform/orgs/current/access-policies`
- `get(accessPolicyId:)`: `GET /api/v1/platform/orgs/current/access-policies/{accessPolicyId}`
- `update(accessPolicyId:_:)`: `PATCH /api/v1/platform/orgs/current/access-policies/{accessPolicyId}`
- `delete(accessPolicyId:)`: `DELETE /api/v1/platform/orgs/current/access-policies/{accessPolicyId}`

### `LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Roles`

- `accessPolicies(roleId:_:)`: `POST /api/v1/platform/orgs/current/access-policies/roles/{roleId}/access-policies`

### `LangSmithContracts4.V1.Platform.Orgs.Current.Info`

- `get()`: `GET /api/v1/platform/orgs/current/info`

### `LangSmithContracts4.V1.Platform.Orgs.Current.Members`

- `list(_:)`: `GET /api/v1/platform/orgs/current/members`

### `LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies`

- `create(roleId:_:)`: `POST /api/v1/platform/orgs/current/roles/{roleId}/access-policies`
- `delete(roleId:_:)`: `DELETE /api/v1/platform/orgs/current/roles/{roleId}/access-policies`

### `LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens`

- `list()`: `GET /api/v1/platform/orgs/current/scim/tokens`
- `create(_:)`: `POST /api/v1/platform/orgs/current/scim/tokens`
- `get(scimTokenId:)`: `GET /api/v1/platform/orgs/current/scim/tokens/{scimTokenId}`
- `update(scimTokenId:_:)`: `PATCH /api/v1/platform/orgs/current/scim/tokens/{scimTokenId}`
- `delete(scimTokenId:)`: `DELETE /api/v1/platform/orgs/current/scim/tokens/{scimTokenId}`

### `LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups`

- `list(_:)`: `GET /api/v1/platform/orgs/current/user-groups`
- `create(_:)`: `POST /api/v1/platform/orgs/current/user-groups`
- `get(userGroupId:)`: `GET /api/v1/platform/orgs/current/user-groups/{userGroupId}`
- `update(userGroupId:_:)`: `PATCH /api/v1/platform/orgs/current/user-groups/{userGroupId}`
- `delete(userGroupId:)`: `DELETE /api/v1/platform/orgs/current/user-groups/{userGroupId}`

### `LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies`

- `list(userGroupId:_:)`: `GET /api/v1/platform/orgs/current/user-groups/{userGroupId}/access-policies`
- `create(userGroupId:_:)`: `POST /api/v1/platform/orgs/current/user-groups/{userGroupId}/access-policies`
- `delete(userGroupId:accessPolicyId:_:)`: `DELETE /api/v1/platform/orgs/current/user-groups/{userGroupId}/access-policies/{accessPolicyId}`

### `LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members`

- `list(userGroupId:_:)`: `GET /api/v1/platform/orgs/current/user-groups/{userGroupId}/members`
- `create(userGroupId:_:)`: `POST /api/v1/platform/orgs/current/user-groups/{userGroupId}/members`
- `delete(userGroupId:identityId:)`: `DELETE /api/v1/platform/orgs/current/user-groups/{userGroupId}/members/{identityId}`

### `LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.WorkspaceMembers`

- `list(userGroupId:_:)`: `GET /api/v1/platform/orgs/current/user-groups/{userGroupId}/workspace-members`

### `LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces`

- `list(userGroupId:_:)`: `GET /api/v1/platform/orgs/current/user-groups/{userGroupId}/workspaces`
- `create(userGroupId:_:)`: `POST /api/v1/platform/orgs/current/user-groups/{userGroupId}/workspaces`
- `get(userGroupId:workspaceId:)`: `GET /api/v1/platform/orgs/current/user-groups/{userGroupId}/workspaces/{workspaceId}`
- `update(userGroupId:workspaceId:_:)`: `PATCH /api/v1/platform/orgs/current/user-groups/{userGroupId}/workspaces/{workspaceId}`
- `delete(userGroupId:workspaceId:)`: `DELETE /api/v1/platform/orgs/current/user-groups/{userGroupId}/workspaces/{workspaceId}`

### `LangSmithContracts4.V1.Platform.ProductFeedbacks`

- `create(_:_:)`: `POST /api/v1/platform/product-feedbacks`
- `get(id:)`: `GET /api/v1/platform/product-feedbacks/{id}`

### `LangSmithContracts4.V1.Platform.Sessions.AgentVersions`

- `list(sessionId:)`: `GET /api/v1/platform/sessions/{sessionId}/agent-versions`

### `LangSmithContracts4.V1.Platform.Sessions.Issues.Views`

- `get(sessionId:)`: `GET /api/v1/platform/sessions/{sessionId}/issues/views`

### `LangSmithContracts4.V1.Platform.Sessions.IssuesAgent`

- `get(sessionId:)`: `GET /api/v1/platform/sessions/{sessionId}/issues-agent`
- `create(sessionId:_:)`: `POST /api/v1/platform/sessions/{sessionId}/issues-agent`
- `update(sessionId:_:)`: `PATCH /api/v1/platform/sessions/{sessionId}/issues-agent`
- `delete(sessionId:)`: `DELETE /api/v1/platform/sessions/{sessionId}/issues-agent`

### `LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Overview`

- `update(sessionId:_:)`: `PATCH /api/v1/platform/sessions/{sessionId}/issues-agent/overview`

### `LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Webhooks`

- `rollSecret(sessionId:id:)`: `POST /api/v1/platform/sessions/{sessionId}/issues-agent/webhooks/{id}/roll-secret`

### `LangSmithContracts4.V1.Platform.Sessions.Users`

- `list(sessionId:_:)`: `GET /api/v1/platform/sessions/{sessionId}/users`
- `create(sessionId:_:)`: `POST /api/v1/platform/sessions/{sessionId}/users`
- `get(sessionId:userId:)`: `GET /api/v1/platform/sessions/{sessionId}/users/{userId}`
- `update(sessionId:userId:_:)`: `PATCH /api/v1/platform/sessions/{sessionId}/users/{userId}`

### `LangSmithContracts4.V1.Platform.Tools`

- `list(_:)`: `GET /api/v1/platform/tools`
- `create(_:)`: `POST /api/v1/platform/tools`
- `get(handle:)`: `GET /api/v1/platform/tools/{handle}`
- `update(handle:_:)`: `PATCH /api/v1/platform/tools/{handle}`
- `delete(handle:)`: `DELETE /api/v1/platform/tools/{handle}`

### `LangSmithContracts4.V1.Platform.Tools.Id`

- `get(id:)`: `GET /api/v1/platform/tools/id/{id}`
- `update(id:_:)`: `PATCH /api/v1/platform/tools/id/{id}`
- `delete(id:)`: `DELETE /api/v1/platform/tools/id/{id}`

### `LangSmithContracts4.V1.Platform.TracingViews`

- `list(_:)`: `GET /api/v1/platform/tracing-views`
- `create(_:)`: `POST /api/v1/platform/tracing-views`
- `get(viewId:)`: `GET /api/v1/platform/tracing-views/{viewId}`
- `update(viewId:_:)`: `PATCH /api/v1/platform/tracing-views/{viewId}`
- `delete(viewId:)`: `DELETE /api/v1/platform/tracing-views/{viewId}`

## Laws

- `LangSmith.API.Laws.reads(_:)`

## Left out

- Which event ends the stream of a shared thread's messages, statistics or trace runs: LangChain states none, so such a stream ends where the server closes it, and a cut is not noticed.
- The WebSocket of a sandbox command and of a sandbox tunnel: the calls give the request, not the connection.
- An in-memory fake of the API.

## Notice

The description the code is written from is LangChain's, MIT licensed. It keeps its own licence: `Tests/Fixtures/LICENSE` and `Tests/Fixtures/NOTICE.md`, which also lists the corrections. Our AGPL and commercial licence cover only what we add. This package is independent of LangChain.

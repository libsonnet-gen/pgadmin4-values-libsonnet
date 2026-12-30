{
  autoscaling: {
    // HPA scaling policies and stabilization windows (`spec.behavior`)
    withBehavior(behavior): { autoscaling+: { behavior: behavior } },
    // HPA scaling policies and stabilization windows (`spec.behavior`)
    //
    // **Note:** This function merges passed data with existing values
    withBehaviorMixin(behavior): { autoscaling+: { behavior+: behavior } },
    // Enables Autoscaling
    //
    // Default: `false`
    withEnabled(enabled): { autoscaling+: { enabled: enabled } },
    // Maximum amount of Replicas
    //
    // Default: `100`
    withMaxReplicas(maxReplicas): { autoscaling+: { maxReplicas: maxReplicas } },
    // Minimum amount of Replicas
    //
    // Default: `1`
    withMinReplicas(minReplicas): { autoscaling+: { minReplicas: minReplicas } },
    // Target CPU Utilization in percentage
    //
    // Default: `80`
    withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } },
    // Target Memory Utilization in percentage, e.g. `80`
    withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { autoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } },
  },
  containerPorts: {
    // Sets http port inside pgadmin container
    //
    // Default: `80`
    withHttp(http): { containerPorts+: { http: http } },
  },
  // Custom [security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) for pgAdmin4 container (default: ``)
  containerSecurityContext: {
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    // Default: `false`
    withEnabled(enabled): { containerSecurityContext+: { enabled: enabled } },
  },
  env: {
    // Transforms each element using the function f.
    mapVariables(f): { env+: { variables: std.map(f, super.variables) } },
    // Context path for serving pgAdmin under a URL prefix, e.g. `/pgadmin4`
    //
    // Default: `""`
    withContextPath(contextPath): { env+: { contextPath: contextPath } },
    // pgAdmin4 default email. Needed chart reinstall for apply changes
    //
    // Default: `"chart@domain.com"`
    withEmail(email): { env+: { email: email } },
    // Allows pgAdmin4 to create session cookies based on IP address
    //
    // Default: `"False"`
    withEnhancedCookieProtection(enhancedCookieProtection): { env+: { enhanced_cookie_protection: enhancedCookieProtection } },
    // pgAdmin4 default password. Needed chart reinstall for apply changes
    //
    // Default: `"SuperSecret"`
    withPassword(password): { env+: { password: password } },
    // Path to a pgpass file, e.g. `/var/lib/pgadmin/storage/pgadmin/file.pgpass`. Defaults to `/pgpass/pgpass` when `pgpass.existingSecret` is set
    //
    // Default: `""`
    withPgpassfile(pgpassfile): { env+: { pgpassfile: pgpassfile } },
    // Additional environment variables as a list of `name`/`value` pairs
    withVariables(variables): { env+: { variables: if std.isArray(v=variables) then variables else [variables] } },
    // Additional environment variables as a list of `name`/`value` pairs
    //
    // **Note:** This function appends passed data to existing values
    withVariablesMixin(variables): { env+: { variables+: if std.isArray(v=variables) then variables else [variables] } },
  },
  global: {
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Global image pull secrets, support both full format (- name: secret) and short format (- secret)
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global image pull secrets, support both full format (- name: secret) and short format (- secret)
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global image pull registry for all images
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
  },
  httpRoute: {
    // Transforms each element using the function f.
    mapHostnames(f): { httpRoute+: { hostnames: std.map(f, super.hostnames) } },
    // Transforms each element using the function f.
    mapMatches(f): { httpRoute+: { matches: std.map(f, super.matches) } },
    // Transforms each element using the function f.
    mapParentRefs(f): { httpRoute+: { parentRefs: std.map(f, super.parentRefs) } },
    // Key-value map for controller-specific metadata
    withAnnotations(annotations): { httpRoute+: { annotations: annotations } },
    // Key-value map for controller-specific metadata
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { httpRoute+: { annotations+: annotations } },
    // Switches from standard Ingress to Gateway API HTTPRoute resource generation
    //
    // Default: `false`
    withEnabled(enabled): { httpRoute+: { enabled: enabled } },
    // FQDNs for Layer 7 matching. If empty, matches all hostnames on the parent Gateway/ListenerSet listeners (no need to set them when `listenerSet.enabled` is true)
    withHostnames(hostnames): { httpRoute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // FQDNs for Layer 7 matching. If empty, matches all hostnames on the parent Gateway/ListenerSet listeners (no need to set them when `listenerSet.enabled` is true)
    //
    // **Note:** This function appends passed data to existing values
    withHostnamesMixin(hostnames): { httpRoute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // Additional labels to add to the generated HTTPRoute resource metadata.
    withLabels(labels): { httpRoute+: { labels: labels } },
    // Additional labels to add to the generated HTTPRoute resource metadata.
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { httpRoute+: { labels+: labels } },
    // Optional listener name of the chart's ListenerSet to attach to (only used when `parentRefs` is empty and `listenerSet.enabled` is true). Attaches to all listeners if empty
    //
    // Default: `""`
    withListenerSetSectionName(listenerSetSectionName): { httpRoute+: { listenerSetSectionName: listenerSetSectionName } },
    // Core routing rules (path/headers) and backendRefs; evaluated in order until a match occurs
    withMatches(matches): { httpRoute+: { matches: if std.isArray(v=matches) then matches else [matches] } },
    // Core routing rules (path/headers) and backendRefs; evaluated in order until a match occurs
    //
    // **Note:** This function appends passed data to existing values
    withMatchesMixin(matches): { httpRoute+: { matches+: if std.isArray(v=matches) then matches else [matches] } },
    // Binds this route to specific Gateway resources (name/namespace), enabling the data plane attachment. If empty and `listenerSet.enabled` is true, the route attaches to the chart's ListenerSet
    withParentRefs(parentRefs): { httpRoute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // Binds this route to specific Gateway resources (name/namespace), enabling the data plane attachment. If empty and `listenerSet.enabled` is true, the route attaches to the chart's ListenerSet
    //
    // **Note:** This function appends passed data to existing values
    withParentRefsMixin(parentRefs): { httpRoute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
  },
  image: {
    // Docker image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Docker image registry
    //
    // Default: `"docker.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // Docker image
    //
    // Default: `"dpage/pgadmin4"`
    withRepository(repository): { image+: { repository: repository } },
    // Docker image tag
    //
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  ingress: {
    // Helpers to construct a single item of `hosts`.
    //
    // Ingress hosts, each with a `host` and a list of `paths` (`path`, `pathType`)
    hosts: {
      // Transforms each element using the function f.
      mapPaths(f): { paths: std.map(f, super.paths) },
      // Helpers to construct a single item of `paths`.
      paths: {
        // Default: `"/"`
        withPath(path): { path: path },
        // Default: `"Prefix"`
        withPathType(pathType): { pathType: pathType },
      },
      // Default: `"chart-example.local"`
      withHost(host): { host: host },
      withPaths(paths): { paths: if std.isArray(v=paths) then paths else [paths] },
      // **Note:** This function appends passed data to existing values
      withPathsMixin(paths): { paths+: if std.isArray(v=paths) then paths else [paths] },
    },
    // Transforms each element using the function f.
    mapHosts(f): { ingress+: { hosts: std.map(f, super.hosts) } },
    // Transforms each element using the function f.
    mapTls(f): { ingress+: { tls: std.map(f, super.tls) } },
    // Ingress annotations
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // Ingress annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Enables Ingress
    //
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    // Ingress hosts, each with a `host` and a list of `paths` (`path`, `pathType`)
    withHosts(hosts): { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } },
    // Ingress hosts, each with a `host` and a list of `paths` (`path`, `pathType`)
    //
    // **Note:** This function appends passed data to existing values
    withHostsMixin(hosts): { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } },
    // Ingress Class Name, e.g. `nginx`
    //
    // Default: `""`
    withIngressClassName(ingressClassName): { ingress+: { ingressClassName: ingressClassName } },
    // Custom labels
    withLabels(labels): { ingress+: { labels: labels } },
    // Custom labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { ingress+: { labels+: labels } },
    // Ingress TLS configuration
    withTls(tls): { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } },
    // Ingress TLS configuration
    //
    // **Note:** This function appends passed data to existing values
    withTlsMixin(tls): { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } },
  },
  init: {
    // Init container CPU/memory resource requests/limits
    withResources(resources): { init+: { resources: resources } },
    // Init container CPU/memory resource requests/limits
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { init+: { resources+: resources } },
  },
  istioIngress: {
    gateway: {
      // Istio gateway ports configuration (default: `{http: {...}, https: {...}}`)
      ports: {
        http: {
          // Default: `true`
          withIsTlsRedirect(isTlsRedirect): { istioIngress+: { gateway+: { ports+: { http+: { isTlsRedirect: isTlsRedirect } } } } },
          // Default: `false`
          withIsTlsTermination(isTlsTermination): { istioIngress+: { gateway+: { ports+: { http+: { isTlsTermination: isTlsTermination } } } } },
          // Default: `80`
          withNumber(number): { istioIngress+: { gateway+: { ports+: { http+: { number: number } } } } },
          // Default: `"HTTP"`
          withProtocol(protocol): { istioIngress+: { gateway+: { ports+: { http+: { protocol: protocol } } } } },
        },
        https: {
          // Default: `false`
          withIsTlsRedirect(isTlsRedirect): { istioIngress+: { gateway+: { ports+: { https+: { isTlsRedirect: isTlsRedirect } } } } },
          // Default: `true`
          withIsTlsTermination(isTlsTermination): { istioIngress+: { gateway+: { ports+: { https+: { isTlsTermination: isTlsTermination } } } } },
          // Default: `443`
          withNumber(number): { istioIngress+: { gateway+: { ports+: { https+: { number: number } } } } },
          // Default: `"HTTPS"`
          withProtocol(protocol): { istioIngress+: { gateway+: { ports+: { https+: { protocol: protocol } } } } },
          // Default: `"SIMPLE"`
          withTlsMode(tlsMode): { istioIngress+: { gateway+: { ports+: { https+: { tlsMode: tlsMode } } } } },
        },
        withHttp(http): { istioIngress+: { gateway+: { ports+: { http: http } } } },
        // **Note:** This function merges passed data with existing values
        withHttpMixin(http): { istioIngress+: { gateway+: { ports+: { http+: http } } } },
        withHttps(https): { istioIngress+: { gateway+: { ports+: { https: https } } } },
        // **Note:** This function merges passed data with existing values
        withHttpsMixin(https): { istioIngress+: { gateway+: { ports+: { https+: https } } } },
      },
      // Enable Istio Gateway resource
      //
      // Default: `false`
      withEnabled(enabled): { istioIngress+: { gateway+: { enabled: enabled } } },
      // Istio gateway ports configuration (default: `{http: {...}, https: {...}}`)
      withPorts(ports): { istioIngress+: { gateway+: { ports: ports } } },
      // Istio gateway ports configuration (default: `{http: {...}, https: {...}}`)
      //
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { istioIngress+: { gateway+: { ports+: ports } } },
    },
    // Transforms each element using the function f.
    mapEndpoints(f): { istioIngress+: { endpoints: std.map(f, super.endpoints) } },
    tls: {
      // Enable TLS for Istio gateway
      //
      // Default: `false`
      withEnabled(enabled): { istioIngress+: { tls+: { enabled: enabled } } },
      // TLS certificate secret name
      //
      // Default: `"my-istio-tls-secret"`
      withSecretCertName(secretCertName): { istioIngress+: { tls+: { secretCertName: secretCertName } } },
    },
    virtualService: {
      // VirtualService routing config (default: `{}`)
      config: {
        // Helpers to construct a single item of `http`.
        http: {
          corsPolicy: {
            // Helpers to construct a single item of `allowOrigins`.
            allowOrigins: {
              // Default: `"*"`
              withExact(exact): { exact: exact },
            },
            // Transforms each element using the function f.
            mapAllowHeaders(f): { corsPolicy+: { allowHeaders: std.map(f, super.allowHeaders) } },
            // Transforms each element using the function f.
            mapAllowMethods(f): { corsPolicy+: { allowMethods: std.map(f, super.allowMethods) } },
            // Transforms each element using the function f.
            mapAllowOrigins(f): { corsPolicy+: { allowOrigins: std.map(f, super.allowOrigins) } },
            // Transforms each element using the function f.
            mapExposeHeaders(f): { corsPolicy+: { exposeHeaders: std.map(f, super.exposeHeaders) } },
            withAllowHeaders(allowHeaders): { corsPolicy+: { allowHeaders: if std.isArray(v=allowHeaders) then allowHeaders else [allowHeaders] } },
            // **Note:** This function appends passed data to existing values
            withAllowHeadersMixin(allowHeaders): { corsPolicy+: { allowHeaders+: if std.isArray(v=allowHeaders) then allowHeaders else [allowHeaders] } },
            withAllowMethods(allowMethods): { corsPolicy+: { allowMethods: if std.isArray(v=allowMethods) then allowMethods else [allowMethods] } },
            // **Note:** This function appends passed data to existing values
            withAllowMethodsMixin(allowMethods): { corsPolicy+: { allowMethods+: if std.isArray(v=allowMethods) then allowMethods else [allowMethods] } },
            withAllowOrigins(allowOrigins): { corsPolicy+: { allowOrigins: if std.isArray(v=allowOrigins) then allowOrigins else [allowOrigins] } },
            // **Note:** This function appends passed data to existing values
            withAllowOriginsMixin(allowOrigins): { corsPolicy+: { allowOrigins+: if std.isArray(v=allowOrigins) then allowOrigins else [allowOrigins] } },
            withExposeHeaders(exposeHeaders): { corsPolicy+: { exposeHeaders: if std.isArray(v=exposeHeaders) then exposeHeaders else [exposeHeaders] } },
            // **Note:** This function appends passed data to existing values
            withExposeHeadersMixin(exposeHeaders): { corsPolicy+: { exposeHeaders+: if std.isArray(v=exposeHeaders) then exposeHeaders else [exposeHeaders] } },
            // Default: `"24h"`
            withMaxAge(maxAge): { corsPolicy+: { maxAge: maxAge } },
          },
          // Transforms each element using the function f.
          mapMatch(f): { match: std.map(f, super.match) },
          // Transforms each element using the function f.
          mapRoute(f): { route: std.map(f, super.route) },
          // Helpers to construct a single item of `match`.
          match: {
            uri: {
              // Default: `"/"`
              withPrefix(prefix): { uri+: { prefix: prefix } },
            },
            withUri(uri): { uri: uri },
            // **Note:** This function merges passed data with existing values
            withUriMixin(uri): { uri+: uri },
          },
          rewrite: {
            // Default: `"/"`
            withUri(uri): { rewrite+: { uri: uri } },
          },
          // Helpers to construct a single item of `route`.
          route: {
            destination: {
              // Default: `80`
              withPortNumber(portNumber): { destination+: { portNumber: portNumber } },
            },
            withDestination(destination): { destination: destination },
            // **Note:** This function merges passed data with existing values
            withDestinationMixin(destination): { destination+: destination },
            // Default: `100`
            withWeight(weight): { weight: weight },
          },
          withCorsPolicy(corsPolicy): { corsPolicy: corsPolicy },
          // **Note:** This function merges passed data with existing values
          withCorsPolicyMixin(corsPolicy): { corsPolicy+: corsPolicy },
          withMatch(match): { match: if std.isArray(v=match) then match else [match] },
          // **Note:** This function appends passed data to existing values
          withMatchMixin(match): { match+: if std.isArray(v=match) then match else [match] },
          // Default: `"pgadmin-route"`
          withName(name): { name: name },
          withRewrite(rewrite): { rewrite: rewrite },
          // **Note:** This function merges passed data with existing values
          withRewriteMixin(rewrite): { rewrite+: rewrite },
          withRoute(route): { route: if std.isArray(v=route) then route else [route] },
          // **Note:** This function appends passed data to existing values
          withRouteMixin(route): { route+: if std.isArray(v=route) then route else [route] },
        },
        // Transforms each element using the function f.
        mapHttp(f): { istioIngress+: { virtualService+: { config+: { http: std.map(f, super.http) } } } },
        // Transforms the element whose `name` matches using transformFunc.
        mapHttpByName(name, transformFunc): { istioIngress+: { virtualService+: { config+: { http: [if c.name == name then transformFunc(c) else c for c in super.http] } } } },
        withHttp(http): { istioIngress+: { virtualService+: { config+: { http: if std.isArray(v=http) then http else [http] } } } },
        // **Note:** This function appends passed data to existing values
        withHttpMixin(http): { istioIngress+: { virtualService+: { config+: { http+: if std.isArray(v=http) then http else [http] } } } },
      },
      // VirtualService routing config (default: `{}`)
      withConfig(config): { istioIngress+: { virtualService+: { config: config } } },
      // VirtualService routing config (default: `{}`)
      //
      // **Note:** This function merges passed data with existing values
      withConfigMixin(config): { istioIngress+: { virtualService+: { config+: config } } },
      // Enable Istio VirtualService
      //
      // Default: `false`
      withEnabled(enabled): { istioIngress+: { virtualService+: { enabled: enabled } } },
      // VirtualService gateway name
      //
      // Default: `""`
      withGateway(gateway): { istioIngress+: { virtualService+: { gateway: gateway } } },
    },
    // Enable Istio Gateway instead of Ingress
    //
    // Default: `false`
    withEnabled(enabled): { istioIngress+: { enabled: enabled } },
    // Hosts served by Istio Gateway (default: `[""]`)
    withEndpoints(endpoints): { istioIngress+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    // Hosts served by Istio Gateway (default: `[""]`)
    //
    // **Note:** This function appends passed data to existing values
    withEndpointsMixin(endpoints): { istioIngress+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    withGateway(gateway): { istioIngress+: { gateway: gateway } },
    // **Note:** This function merges passed data with existing values
    withGatewayMixin(gateway): { istioIngress+: { gateway+: gateway } },
    // Label selector for Istio Ingress Gateway pods
    //
    // Default: `""`
    withSelector(selector): { istioIngress+: { selector: selector } },
    withTls(tls): { istioIngress+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { istioIngress+: { tls+: tls } },
    withVirtualService(virtualService): { istioIngress+: { virtualService: virtualService } },
    // **Note:** This function merges passed data with existing values
    withVirtualServiceMixin(virtualService): { istioIngress+: { virtualService+: virtualService } },
  },
  listenerSet: {
    // Transforms each element using the function f.
    mapListeners(f): { listenerSet+: { listeners: std.map(f, super.listeners) } },
    // Key-value map for controller-specific metadata
    withAnnotations(annotations): { listenerSet+: { annotations: annotations } },
    // Key-value map for controller-specific metadata
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { listenerSet+: { annotations+: annotations } },
    // Enables Gateway API ListenerSet resource generation
    //
    // Default: `false`
    withEnabled(enabled): { listenerSet+: { enabled: enabled } },
    // Additional labels to add to the generated ListenerSet resource metadata.
    withLabels(labels): { listenerSet+: { labels: labels } },
    // Additional labels to add to the generated ListenerSet resource metadata.
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { listenerSet+: { labels+: labels } },
    // Listeners to add to the parent Gateway (`name`, `port`, `protocol`, and optionally `hostname`, `tls`, `allowedRoutes`)
    withListeners(listeners): { listenerSet+: { listeners: if std.isArray(v=listeners) then listeners else [listeners] } },
    // Listeners to add to the parent Gateway (`name`, `port`, `protocol`, and optionally `hostname`, `tls`, `allowedRoutes`)
    //
    // **Note:** This function appends passed data to existing values
    withListenersMixin(listeners): { listenerSet+: { listeners+: if std.isArray(v=listeners) then listeners else [listeners] } },
    // Gateway the listeners are attached to (`name`, and optionally `namespace`, `group`, `kind`)
    withParentRef(parentRef): { listenerSet+: { parentRef: parentRef } },
    // Gateway the listeners are attached to (`name`, and optionally `namespace`, `group`, `kind`)
    //
    // **Note:** This function merges passed data with existing values
    withParentRefMixin(parentRef): { listenerSet+: { parentRef+: parentRef } },
  },
  // [liveness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) initial delay and timeout (default: ``)
  livenessProbe: {
    // Default: `3`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    // Default: `20`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapArgs(f): { args: std.map(f, super.args) },
  // Transforms each element using the function f.
  mapCommand(f): { command: std.map(f, super.command) },
  // Transforms each element using the function f.
  mapEnvVarsExtra(f): { envVarsExtra: std.map(f, super.envVarsExtra) },
  // Transforms each element using the function f.
  mapEnvVarsFromConfigMaps(f): { envVarsFromConfigMaps: std.map(f, super.envVarsFromConfigMaps) },
  // Transforms each element using the function f.
  mapEnvVarsFromSecrets(f): { envVarsFromSecrets: std.map(f, super.envVarsFromSecrets) },
  // Transforms each element using the function f.
  mapExtraConfigmapMounts(f): { extraConfigmapMounts: std.map(f, super.extraConfigmapMounts) },
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  // Transforms each element using the function f.
  mapExtraSecretMounts(f): { extraSecretMounts: std.map(f, super.extraSecretMounts) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  networkPolicy: {
    // Enables Network Policy
    //
    // Default: `true`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
  },
  persistentVolume: {
    // Transforms each element using the function f.
    mapAccessModes(f): { persistentVolume+: { accessModes: std.map(f, super.accessModes) } },
    // Persistent Volume access modes (default: `[ReadWriteOnce]`)
    withAccessModes(accessModes): { persistentVolume+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // Persistent Volume access modes (default: `[ReadWriteOnce]`)
    //
    // **Note:** This function appends passed data to existing values
    withAccessModesMixin(accessModes): { persistentVolume+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // Persistent Volume Claim annotations
    withAnnotations(annotations): { persistentVolume+: { annotations: annotations } },
    // Persistent Volume Claim annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { persistentVolume+: { annotations+: annotations } },
    // If true, pgAdmin4 will create a Persistent Volume Claim
    //
    // Default: `true`
    withEnabled(enabled): { persistentVolume+: { enabled: enabled } },
    // Persistent Volume existing claim name
    //
    // Default: `""`
    withExistingClaim(existingClaim): { persistentVolume+: { existingClaim: existingClaim } },
    // Persistent Volume size
    //
    // Default: `"10Gi"`
    withSize(size): { persistentVolume+: { size: size } },
    // Persistent Volume Storage Class. `-` sets an empty storageClassName; empty uses the cluster default
    //
    // Default: `""`
    withStorageClass(storageClass): { persistentVolume+: { storageClass: storageClass } },
    // Subdirectory of the volume to mount at
    //
    // Default: `""`
    withSubPath(subPath): { persistentVolume+: { subPath: subPath } },
  },
  pgpass: {
    // Existing Secret with a pgpass file. An init container copies it into the pod with mode 0600 and the chart sets `PGPASSFILE`, unless `env.pgpassfile` is set
    //
    // Default: `""`
    withExistingSecret(existingSecret): { pgpass+: { existingSecret: existingSecret } },
    // Key in `pgpass.existingSecret` that holds the pgpass file
    //
    // Default: `"pgpass"`
    withKey(key): { pgpass+: { key: key } },
  },
  podDisruptionBudget: {
    // Creates a PodDisruptionBudget
    //
    // Default: `false`
    withEnabled(enabled): { podDisruptionBudget+: { enabled: enabled } },
    // Pods that may be unavailable at once. Takes precedence over `minAvailable`
    withMaxUnavailable(maxUnavailable): { podDisruptionBudget+: { maxUnavailable: maxUnavailable } },
    // Pods that must stay available during voluntary disruptions
    //
    // Default: `1`
    withMinAvailable(minAvailable): { podDisruptionBudget+: { minAvailable: minAvailable } },
  },
  preferences: {
    // Preferences Data
    withData(data): { preferences+: { data: data } },
    // Preferences Data
    //
    // **Note:** This function merges passed data with existing values
    withDataMixin(data): { preferences+: { data+: data } },
    // Specify if to create preferences configmap and mount it
    //
    // Default: `false`
    withEnabled(enabled): { preferences+: { enabled: enabled } },
    // The name of a configMap containing your Preferences
    //
    // Default: `""`
    withExistingConfigMap(existingConfigMap): { preferences+: { existingConfigMap: existingConfigMap } },
  },
  // [readiness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) initial delay and timeout (default: ``)
  readinessProbe: {
    // Default: `3`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    // Default: `3`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  secretKeys: {
    // Name of key in existing secret to use for default pgadmin credentials. Only used when `existingSecret` is set.
    //
    // Default: `"password"`
    withPgadminPasswordKey(pgadminPasswordKey): { secretKeys+: { pgadminPasswordKey: pgadminPasswordKey } },
  },
  // Custom [pod security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) for pgAdmin4 pod (default: ``)
  securityContext: {
    // Default: `5050`
    withFsGroup(fsGroup): { securityContext+: { fsGroup: fsGroup } },
    // Default: `5050`
    withRunAsGroup(runAsGroup): { securityContext+: { runAsGroup: runAsGroup } },
    // Default: `5050`
    withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
  },
  serverDefinitions: {
    // Annotations for ConfigMap or Secret, if you are not using existing resources. Useful for cluster webhooks
    withAnnotations(annotations): { serverDefinitions+: { annotations: annotations } },
    // Annotations for ConfigMap or Secret, if you are not using existing resources. Useful for cluster webhooks
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serverDefinitions+: { annotations+: annotations } },
    // Enables Server Definitions
    //
    // Default: `false`
    withEnabled(enabled): { serverDefinitions+: { enabled: enabled } },
    // The name of a configMap containing Server Definitions. Only used when `serverDefinitions.resourceType` is `ConfigMap`
    //
    // Default: `""`
    withExistingConfigmap(existingConfigmap): { serverDefinitions+: { existingConfigmap: existingConfigmap } },
    // The name of a Secret containing Server Definitions. Only used when `serverDefinitions.resourceType` is `Secret`
    //
    // Default: `""`
    withExistingSecret(existingSecret): { serverDefinitions+: { existingSecret: existingSecret } },
    // The type of resource to deploy server definitions (either `ConfigMap` or `Secret`)
    //
    // Default: `"ConfigMap"`
    withResourceType(resourceType): { serverDefinitions+: { resourceType: resourceType } },
    // Pre-configured server parameters
    withServers(servers): { serverDefinitions+: { servers: servers } },
    // When `resourceType` = `Secret` put raw JSON under `stringData:` instead of base-64 under `data:`. Useful for debugging
    //
    // Default: `false`
    withUseStringData(useStringData): { serverDefinitions+: { useStringData: useStringData } },
  },
  service: {
    // Service Annotations
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // Service Annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // Service type Cluster IP
    //
    // Default: `""`
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    // Service Load Balancer IP
    //
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // Kubernetes service nodePort
    withNodePort(nodePort): { service+: { nodePort: nodePort } },
    // Service port
    //
    // Default: `80`
    withPort(port): { service+: { port: port } },
    // Name of the port on the service
    //
    // Default: `"http"`
    withPortName(portName): { service+: { portName: portName } },
    // Container port the Service targets, a number or a port name. Empty means the port named `service.portName`
    //
    // Default: `""`
    withTargetPort(targetPort): { service+: { targetPort: targetPort } },
    // Service type (ClusterIP, NodePort or LoadBalancer)
    //
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Annotations to add to the service account.
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Annotations to add to the service account.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Opt out of API credential automounting.
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Creates a ServiceAccount for the pod.
    //
    // Default: `false`
    withCreate(create): { serviceAccount+: { create: create } },
    // The name of the service account. Otherwise uses the fullname.
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  // [startup probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) initial delay and timeout (default: ``)
  startupProbe: {
    // Default: `18`
    withFailureThreshold(failureThreshold): { startupProbe+: { failureThreshold: failureThreshold } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { startupProbe+: { periodSeconds: periodSeconds } },
  },
  test: {
    // Custom [pod security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) for test pod (default: `{readOnlyRootFilesystem: true, allowPrivilegeEscalation: false, capabilities: {drop: [ALL]}, seccompProfile: {type: RuntimeDefault}}`)
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { test+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { test+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { test+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { test+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { test+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { test+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { test+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { test+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      withSeccompProfile(seccompProfile): { test+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { test+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    image: {
      // Docker image registry for test
      //
      // Default: `"docker.io"`
      withRegistry(registry): { test+: { image+: { registry: registry } } },
      // Docker image for test
      //
      // Default: `"busybox"`
      withRepository(repository): { test+: { image+: { repository: repository } } },
      // Docker image tag for test
      //
      // Default: `"1.38.0"`
      withTag(tag): { test+: { image+: { tag: tag } } },
    },
    // Custom [security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) for test Pod (default: ``)
    securityContext: {
      // Default: `5051`
      withFsGroup(fsGroup): { test+: { securityContext+: { fsGroup: fsGroup } } },
      // Default: `5051`
      withRunAsGroup(runAsGroup): { test+: { securityContext+: { runAsGroup: runAsGroup } } },
      // Default: `5051`
      withRunAsUser(runAsUser): { test+: { securityContext+: { runAsUser: runAsUser } } },
    },
    // Custom [pod security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) for test pod (default: `{readOnlyRootFilesystem: true, allowPrivilegeEscalation: false, capabilities: {drop: [ALL]}, seccompProfile: {type: RuntimeDefault}}`)
    withContainerSecurityContext(containerSecurityContext): { test+: { containerSecurityContext: containerSecurityContext } },
    // Custom [pod security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) for test pod (default: `{readOnlyRootFilesystem: true, allowPrivilegeEscalation: false, capabilities: {drop: [ALL]}, seccompProfile: {type: RuntimeDefault}}`)
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { test+: { containerSecurityContext+: containerSecurityContext } },
    // Enables test
    //
    // Default: `true`
    withEnabled(enabled): { test+: { enabled: enabled } },
    // [Hook deletion policy](https://helm.sh/docs/topics/charts_hooks/#hook-deletion-policies) for the test Pod. Use `before-hook-creation` to keep the Pod so you can read its logs
    //
    // Default: `"hook-succeeded"`
    withHookDeletePolicy(hookDeletePolicy): { test+: { hookDeletePolicy: hookDeletePolicy } },
    withImage(image): { test+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { test+: { image+: image } },
    // CPU/memory resource requests/limits for test
    withResources(resources): { test+: { resources: resources } },
    // CPU/memory resource requests/limits for test
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { test+: { resources+: resources } },
    // Custom [security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) for test Pod (default: ``)
    withSecurityContext(securityContext): { test+: { securityContext: securityContext } },
    // Custom [security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) for test Pod (default: ``)
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { test+: { securityContext+: securityContext } },
  },
  volumePermissions: {
    // Enables init container that changes volume permissions in the data directory
    //
    // Default: `false`
    withEnabled(enabled): { VolumePermissions+: { enabled: enabled } },
  },
  // Node affinity for pod assignment
  withAffinity(affinity): { affinity: affinity },
  // Node affinity for pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Deployment Annotations
  withAnnotations(annotations): { annotations: annotations },
  // Deployment Annotations
  //
  // **Note:** This function merges passed data with existing values
  withAnnotationsMixin(annotations): { annotations+: annotations },
  // Deployment arguments override
  withArgs(args): { args: if std.isArray(v=args) then args else [args] },
  // Deployment arguments override
  //
  // **Note:** This function appends passed data to existing values
  withArgsMixin(args): { args+: if std.isArray(v=args) then args else [args] },
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  // Container command override
  withCommand(command): { command: if std.isArray(v=command) then command else [command] },
  // Container command override
  //
  // **Note:** This function appends passed data to existing values
  withCommandMixin(command): { command+: if std.isArray(v=command) then command else [command] },
  // Add labels to all the deployed resources
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Add labels to all the deployed resources
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  withContainerPorts(containerPorts): { containerPorts: containerPorts },
  // **Note:** This function merges passed data with existing values
  withContainerPortsMixin(containerPorts): { containerPorts+: containerPorts },
  // Custom [security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) for pgAdmin4 container (default: ``)
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // Custom [security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) for pgAdmin4 container (default: ``)
  //
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  // DNS config for pods
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // DNS config for pods
  //
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  // DNS policy for pods
  //
  // Default: `""`
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  withEnv(env): { env: env },
  // **Note:** This function merges passed data with existing values
  withEnvMixin(env): { env+: env },
  // Array of arbitrary environment variable definitions (e.g., for fetching from Kubernetes Secrets)
  withEnvVarsExtra(envVarsExtra): { envVarsExtra: if std.isArray(v=envVarsExtra) then envVarsExtra else [envVarsExtra] },
  // Array of arbitrary environment variable definitions (e.g., for fetching from Kubernetes Secrets)
  //
  // **Note:** This function appends passed data to existing values
  withEnvVarsExtraMixin(envVarsExtra): { envVarsExtra+: if std.isArray(v=envVarsExtra) then envVarsExtra else [envVarsExtra] },
  // Array of ConfigMap names to load as environment variables
  withEnvVarsFromConfigMaps(envVarsFromConfigMaps): { envVarsFromConfigMaps: if std.isArray(v=envVarsFromConfigMaps) then envVarsFromConfigMaps else [envVarsFromConfigMaps] },
  // Array of ConfigMap names to load as environment variables
  //
  // **Note:** This function appends passed data to existing values
  withEnvVarsFromConfigMapsMixin(envVarsFromConfigMaps): { envVarsFromConfigMaps+: if std.isArray(v=envVarsFromConfigMaps) then envVarsFromConfigMaps else [envVarsFromConfigMaps] },
  // Array of Secret names to load as environment variables
  withEnvVarsFromSecrets(envVarsFromSecrets): { envVarsFromSecrets: if std.isArray(v=envVarsFromSecrets) then envVarsFromSecrets else [envVarsFromSecrets] },
  // Array of Secret names to load as environment variables
  //
  // **Note:** This function appends passed data to existing values
  withEnvVarsFromSecretsMixin(envVarsFromSecrets): { envVarsFromSecrets+: if std.isArray(v=envVarsFromSecrets) then envVarsFromSecrets else [envVarsFromSecrets] },
  // The name of an existing secret containing the pgadmin4 default password and, optionally, Server Definitions.
  //
  // Default: `""`
  withExistingSecret(existingSecret): { existingSecret: existingSecret },
  // Additional configMap volume mounts for pgadmin4 pod
  withExtraConfigmapMounts(extraConfigmapMounts): { extraConfigmapMounts: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] },
  // Additional configMap volume mounts for pgadmin4 pod
  //
  // **Note:** This function appends passed data to existing values
  withExtraConfigmapMountsMixin(extraConfigmapMounts): { extraConfigmapMounts+: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] },
  // Sidecar containers to add to the pgadmin4 pod
  //
  // Default: `""`
  withExtraContainers(extraContainers): { extraContainers: extraContainers },
  // List of extra manifests to deploy
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // List of extra manifests to deploy
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Sidecar init containers to add to the pgadmin4 pod
  //
  // Default: `""`
  withExtraInitContainers(extraInitContainers): { extraInitContainers: extraInitContainers },
  // Additional secret volume mounts for pgadmin4 pod
  withExtraSecretMounts(extraSecretMounts): { extraSecretMounts: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] },
  // Additional secret volume mounts for pgadmin4 pod
  //
  // **Note:** This function appends passed data to existing values
  withExtraSecretMountsMixin(extraSecretMounts): { extraSecretMounts+: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] },
  // Additional volume mounts for the pgadmin4 container
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Additional volume mounts for the pgadmin4 container
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Additional volumes for the pgadmin4 pod
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Additional volumes for the pgadmin4 pod
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Override the full resource name
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // Add entries to Pod /etc/hosts
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // Add entries to Pod /etc/hosts
  //
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  withHttpRoute(httpRoute): { httpRoute: httpRoute },
  // **Note:** This function merges passed data with existing values
  withHttpRouteMixin(httpRoute): { httpRoute+: httpRoute },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Docker image pull secrets
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Docker image pull secrets
  //
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  withInit(init): { init: init },
  // **Note:** This function merges passed data with existing values
  withInitMixin(init): { init+: init },
  withIstioIngress(istioIngress): { istioIngress: istioIngress },
  // **Note:** This function merges passed data with existing values
  withIstioIngressMixin(istioIngress): { istioIngress+: istioIngress },
  withListenerSet(listenerSet): { listenerSet: listenerSet },
  // **Note:** This function merges passed data with existing values
  withListenerSetMixin(listenerSet): { listenerSet+: listenerSet },
  // [liveness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) initial delay and timeout (default: ``)
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // [liveness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) initial delay and timeout (default: ``)
  //
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // Override the chart name used in resource names and labels
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Namespace where to deploy resources
  withNamespace(namespace): { namespace: namespace },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  // Node labels for pod assignment
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node labels for pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPersistentVolume(persistentVolume): { persistentVolume: persistentVolume },
  // **Note:** This function merges passed data with existing values
  withPersistentVolumeMixin(persistentVolume): { persistentVolume+: persistentVolume },
  withPgpass(pgpass): { pgpass: pgpass },
  // **Note:** This function merges passed data with existing values
  withPgpassMixin(pgpass): { pgpass+: pgpass },
  // Annotations for pod
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Annotations for pod
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  // Labels for pod
  withPodLabels(podLabels): { podLabels: podLabels },
  // Labels for pod
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPreferences(preferences): { preferences: preferences },
  // **Note:** This function merges passed data with existing values
  withPreferencesMixin(preferences): { preferences+: preferences },
  // Deployment priorityClassName
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  // [readiness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) initial delay and timeout (default: ``)
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // [readiness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) initial delay and timeout (default: ``)
  //
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // Number of pgadmin4 replicas
  //
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  // CPU/memory resource requests/limits
  withResources(resources): { resources: resources },
  // CPU/memory resource requests/limits
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // The number of old history to retain to allow rollback
  //
  // Default: `10`
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  withSecretKeys(secretKeys): { secretKeys: secretKeys },
  // **Note:** This function merges passed data with existing values
  withSecretKeysMixin(secretKeys): { secretKeys+: secretKeys },
  // Custom [pod security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) for pgAdmin4 pod (default: ``)
  withSecurityContext(securityContext): { securityContext: securityContext },
  // Custom [pod security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/) for pgAdmin4 pod (default: ``)
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withServerDefinitions(serverDefinitions): { serverDefinitions: serverDefinitions },
  // **Note:** This function merges passed data with existing values
  withServerDefinitionsMixin(serverDefinitions): { serverDefinitions+: serverDefinitions },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  // [startup probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) initial delay and timeout (default: ``)
  withStartupProbe(startupProbe): { startupProbe: startupProbe },
  // [startup probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) initial delay and timeout (default: ``)
  //
  // **Note:** This function merges passed data with existing values
  withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
  // Specifies the strategy used to replace old Pods by new ones
  withStrategy(strategy): { strategy: strategy },
  // Specifies the strategy used to replace old Pods by new ones
  //
  // **Note:** This function merges passed data with existing values
  withStrategyMixin(strategy): { strategy+: strategy },
  // Templated annotations for pod
  //
  // Default: `""`
  withTemplatedPodAnnotations(templatedPodAnnotations): { templatedPodAnnotations: templatedPodAnnotations },
  withTest(test): { test: test },
  // **Note:** This function merges passed data with existing values
  withTestMixin(test): { test+: test },
  // Node tolerations for pod assignment
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Node tolerations for pod assignment
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Topology spread constraints for pods
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Topology spread constraints for pods
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  withVolumePermissions(volumePermissions): { VolumePermissions: volumePermissions },
  // **Note:** This function merges passed data with existing values
  withVolumePermissionsMixin(volumePermissions): { VolumePermissions+: volumePermissions },
  withWorkload(workload): { workload: workload },
  // **Note:** This function merges passed data with existing values
  withWorkloadMixin(workload): { workload+: workload },
  workload: {
    // Workload type (Deployment or StatefulSet)
    //
    // Default: `"Deployment"`
    withKind(kind): { workload+: { kind: kind } },
  },
}

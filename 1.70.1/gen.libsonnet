{
  // Horizontal Pod Autoscaling
  autoscaling: {
    // Scaling policies and stabilization windows (autoscaling/v2 spec.behavior)
    withBehavior(behavior): { autoscaling+: { behavior: behavior } },
    // Scaling policies and stabilization windows (autoscaling/v2 spec.behavior)
    //
    // **Note:** This function merges passed data with existing values
    withBehaviorMixin(behavior): { autoscaling+: { behavior+: behavior } },
    // Default: `false`
    withEnabled(enabled): { autoscaling+: { enabled: enabled } },
    // Default: `100`
    withMaxReplicas(maxReplicas): { autoscaling+: { maxReplicas: maxReplicas } },
    // Default: `1`
    withMinReplicas(minReplicas): { autoscaling+: { minReplicas: minReplicas } },
    // Default: `80`
    withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } },
  },
  // Container port configuration
  containerPorts: {
    // Default: `80`
    withHttp(http): { containerPorts+: { http: http } },
  },
  // Container security context See the README "Hardening" section for restricted Pod Security settings
  containerSecurityContext: {
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    // Default: `false`
    withEnabled(enabled): { containerSecurityContext+: { enabled: enabled } },
  },
  // pgAdmin4 startup configuration Values in here get injected as environment variables Chart reinstall needed to apply changes
  env: {
    // Transforms each element using the function f.
    mapVariables(f): { env+: { variables: std.map(f, super.variables) } },
    // Can be email or nickname
    //
    // Default: `"chart@domain.com"`
    withEmail(email): { env+: { email: email } },
    // If True, allows pgAdmin4 to create session cookies based on IP address
    //
    // Default: `"False"`
    withEnhancedCookieProtection(enhancedCookieProtection): { env+: { enhanced_cookie_protection: enhancedCookieProtection } },
    // Default: `"SuperSecret"`
    withPassword(password): { env+: { password: password } },
    // Add custom environment variables that will be injected to deployment
    withVariables(variables): { env+: { variables: if std.isArray(v=variables) then variables else [variables] } },
    // Add custom environment variables that will be injected to deployment
    //
    // **Note:** This function appends passed data to existing values
    withVariablesMixin(variables): { env+: { variables+: if std.isArray(v=variables) then variables else [variables] } },
  },
  // Global image configuration
  global: {
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Add additional image pull secrets globally Support both full format (- name: secret) and short format (- secret) These will be merged with any chart-specific pull secrets
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Add additional image pull secrets globally Support both full format (- name: secret) and short format (- secret) These will be merged with any chart-specific pull secrets
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Overrides the Docker registry globally for all images
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
  },
  // HTTP route configuration
  httpRoute: {
    // Transforms each element using the function f.
    mapHostnames(f): { httpRoute+: { hostnames: std.map(f, super.hostnames) } },
    // Transforms each element using the function f.
    mapMatches(f): { httpRoute+: { matches: std.map(f, super.matches) } },
    // Transforms each element using the function f.
    mapParentRefs(f): { httpRoute+: { parentRefs: std.map(f, super.parentRefs) } },
    withAnnotations(annotations): { httpRoute+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { httpRoute+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { httpRoute+: { enabled: enabled } },
    withHostnames(hostnames): { httpRoute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // **Note:** This function appends passed data to existing values
    withHostnamesMixin(hostnames): { httpRoute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    withLabels(labels): { httpRoute+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { httpRoute+: { labels+: labels } },
    withMatches(matches): { httpRoute+: { matches: if std.isArray(v=matches) then matches else [matches] } },
    // **Note:** This function appends passed data to existing values
    withMatchesMixin(matches): { httpRoute+: { matches+: if std.isArray(v=matches) then matches else [matches] } },
    withParentRefs(parentRefs): { httpRoute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // **Note:** This function appends passed data to existing values
    withParentRefsMixin(parentRefs): { httpRoute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
  },
  // pgAdmin4 container image
  image: {
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Default: `"docker.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // Default: `"dpage/pgadmin4"`
    withRepository(repository): { image+: { repository: repository } },
    // Overrides the image tag whose default is the chart appVersion
    //
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  // Ingress configuration
  ingress: {
    // Helpers to construct a single item of `hosts`.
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
    // For Kubernetes >= 1.18 you should specify the ingress-controller via the field ingressClassName
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // For Kubernetes >= 1.18 you should specify the ingress-controller via the field ingressClassName
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    withHosts(hosts): { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } },
    // **Note:** This function appends passed data to existing values
    withHostsMixin(hosts): { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } },
    withLabels(labels): { ingress+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { ingress+: { labels+: labels } },
    withTls(tls): { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } },
    // **Note:** This function appends passed data to existing values
    withTlsMixin(tls): { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } },
  },
  // Init container configuration
  init: {
    // Init container resources
    withResources(resources): { init+: { resources: resources } },
    // Init container resources
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { init+: { resources+: resources } },
  },
  // Istio ingress configuration Use Istio Gateway and VirtualService instead of Ingress
  istioIngress: {
    // Defines the ports on the Istio Ingress Gateway
    gateway: {
      ports: {
        http: {
          // If true, the template generates a rule to redirect HTTP->HTTPS
          //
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
          // If true, the gateway terminates TLS (handles HTTPS)
          //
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
      // Default: `false`
      withEnabled(enabled): { istioIngress+: { gateway+: { enabled: enabled } } },
      withPorts(ports): { istioIngress+: { gateway+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { istioIngress+: { gateway+: { ports+: ports } } },
    },
    // Transforms each element using the function f.
    mapEndpoints(f): { istioIngress+: { endpoints: std.map(f, super.endpoints) } },
    // TLS configuration for Istio Gateway
    tls: {
      // Default: `false`
      withEnabled(enabled): { istioIngress+: { tls+: { enabled: enabled } } },
      // The name of the K8s Secret containing the cert Istio's Gateway resource will reference this name in its credentialName field Should be in istio-ingress namespace where istio ingress gateway is installed
      //
      // Default: `"my-istio-tls-secret"`
      withSecretCertName(secretCertName): { istioIngress+: { tls+: { secretCertName: secretCertName } } },
    },
    // Istio VirtualService configuration The VirtualService defines how traffic is routed after it enters the Gateway
    virtualService: {
      config: {
        // Helpers to construct a single item of `http`.
        //
        // http is a list of ordered routing rules. First match wins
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
              // Defaults to the chart Service: <fullname>.<namespace>.svc.cluster.local
              //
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
        // http is a list of ordered routing rules. First match wins
        withHttp(http): { istioIngress+: { virtualService+: { config+: { http: if std.isArray(v=http) then http else [http] } } } },
        // http is a list of ordered routing rules. First match wins
        //
        // **Note:** This function appends passed data to existing values
        withHttpMixin(http): { istioIngress+: { virtualService+: { config+: { http+: if std.isArray(v=http) then http else [http] } } } },
      },
      withConfig(config): { istioIngress+: { virtualService+: { config: config } } },
      // **Note:** This function merges passed data with existing values
      withConfigMixin(config): { istioIngress+: { virtualService+: { config+: config } } },
      // Default: `false`
      withEnabled(enabled): { istioIngress+: { virtualService+: { enabled: enabled } } },
      // Default: `""`
      withGateway(gateway): { istioIngress+: { virtualService+: { gateway: gateway } } },
    },
    // Default: `false`
    withEnabled(enabled): { istioIngress+: { enabled: enabled } },
    // A list of hostnames this Gateway will manage
    withEndpoints(endpoints): { istioIngress+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    // A list of hostnames this Gateway will manage
    //
    // **Note:** This function appends passed data to existing values
    withEndpointsMixin(endpoints): { istioIngress+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    // Defines the ports on the Istio Ingress Gateway
    withGateway(gateway): { istioIngress+: { gateway: gateway } },
    // Defines the ports on the Istio Ingress Gateway
    //
    // **Note:** This function merges passed data with existing values
    withGatewayMixin(gateway): { istioIngress+: { gateway+: gateway } },
    // The label selector for your existing Istio Ingress Gateway pods This tells the Gateway resource which gateway deployment to attach to
    //
    // Default: `""`
    withSelector(selector): { istioIngress+: { selector: selector } },
    // TLS configuration for Istio Gateway
    withTls(tls): { istioIngress+: { tls: tls } },
    // TLS configuration for Istio Gateway
    //
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { istioIngress+: { tls+: tls } },
    // Istio VirtualService configuration The VirtualService defines how traffic is routed after it enters the Gateway
    withVirtualService(virtualService): { istioIngress+: { virtualService: virtualService } },
    // Istio VirtualService configuration The VirtualService defines how traffic is routed after it enters the Gateway
    //
    // **Note:** This function merges passed data with existing values
    withVirtualServiceMixin(virtualService): { istioIngress+: { virtualService+: virtualService } },
  },
  // pgAdmin4 health check probe configuration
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
  // Network policy configuration
  networkPolicy: {
    // Default: `true`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
  },
  // Persistent volume configuration
  persistentVolume: {
    // Transforms each element using the function f.
    mapAccessModes(f): { persistentVolume+: { accessModes: std.map(f, super.accessModes) } },
    // pgAdmin4 Persistent Volume access modes Must match those of existing PV or dynamic provisioner
    withAccessModes(accessModes): { persistentVolume+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // pgAdmin4 Persistent Volume access modes Must match those of existing PV or dynamic provisioner
    //
    // **Note:** This function appends passed data to existing values
    withAccessModesMixin(accessModes): { persistentVolume+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // pgAdmin4 Persistent Volume Claim annotations
    withAnnotations(annotations): { persistentVolume+: { annotations: annotations } },
    // pgAdmin4 Persistent Volume Claim annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { persistentVolume+: { annotations+: annotations } },
    // If true, pgAdmin4 will create/use a Persistent Volume Claim If false, use emptyDir
    //
    // Default: `true`
    withEnabled(enabled): { persistentVolume+: { enabled: enabled } },
    // pgAdmin4 Persistent Volume Size
    //
    // Default: `"10Gi"`
    withSize(size): { persistentVolume+: { size: size } },
    // Subdirectory of pgAdmin4 Persistent Volume to mount Useful if the volume's root directory is not empty
    //
    // Default: `""`
    withSubPath(subPath): { persistentVolume+: { subPath: subPath } },
  },
  // pgpass file for database connections, read from an existing Secret An init container copies it into the pod with mode 0600, which libpq requires and a Secret mount can't provide, and the chart sets PGPASSFILE to the copy unless env.pgpassfile is set
  pgpass: {
    // Default: `""`
    withExistingSecret(existingSecret): { pgpass+: { existingSecret: existingSecret } },
    // Default: `"pgpass"`
    withKey(key): { pgpass+: { key: key } },
  },
  // PodDisruptionBudget for voluntary disruptions such as node drains With a single replica, minAvailable: 1 blocks drains until you scale up
  podDisruptionBudget: {
    // Default: `false`
    withEnabled(enabled): { podDisruptionBudget+: { enabled: enabled } },
    // Default: `1`
    withMinAvailable(minAvailable): { podDisruptionBudget+: { minAvailable: minAvailable } },
  },
  // Pre-load pgAdmin4 with user preferences This mounts a preferences.json file to override default UI settings such as themes, display options, or query tool behavior
  preferences: {
    withData(data): { preferences+: { data: data } },
    // **Note:** This function merges passed data with existing values
    withDataMixin(data): { preferences+: { data+: data } },
    // Enable/disable preferences
    //
    // Default: `false`
    withEnabled(enabled): { preferences+: { enabled: enabled } },
    // If using an existing ConfigMap, it must contain a key named `preferences.json`
    //
    // Default: `""`
    withExistingConfigMap(existingConfigMap): { preferences+: { existingConfigMap: existingConfigMap } },
  },
  readinessProbe: {
    // Default: `3`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    // Default: `3`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Name of key in existing secret to use for default pgadmin credentials Only used when existingSecret is set
  secretKeys: {
    // Default: `"password"`
    withPgadminPasswordKey(pgadminPasswordKey): { secretKeys+: { pgadminPasswordKey: pgadminPasswordKey } },
  },
  // Security context to be added to pgAdmin4 pods
  securityContext: {
    // Default: `5050`
    withFsGroup(fsGroup): { securityContext+: { fsGroup: fsGroup } },
    // Default: `5050`
    withRunAsGroup(runAsGroup): { securityContext+: { runAsGroup: runAsGroup } },
    // Default: `5050`
    withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
  },
  // Pre-load pgAdmin4 with servers at first start-up Servers are imported only the first time the config DB is created
  serverDefinitions: {
    // Annotations for ConfigMap or Secret, if you are not using existing resources
    withAnnotations(annotations): { serverDefinitions+: { annotations: annotations } },
    // Annotations for ConfigMap or Secret, if you are not using existing resources
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serverDefinitions+: { annotations+: annotations } },
    // Enable/disable server import
    //
    // Default: `false`
    withEnabled(enabled): { serverDefinitions+: { enabled: enabled } },
    // Use this only when `resourceType` = ConfigMap - point to an existing ConfigMap that already holds your `servers.json`
    //
    // Default: `""`
    withExistingConfigmap(existingConfigmap): { serverDefinitions+: { existingConfigmap: existingConfigmap } },
    // Use this only when `resourceType` = Secret - point to an existing Secret that already holds your `servers.json`
    //
    // Default: `""`
    withExistingSecret(existingSecret): { serverDefinitions+: { existingSecret: existingSecret } },
    // Storage for the server JSON: ConfigMap - plain text (good for non-secret data) Secret    - base-64 (better for credentials)
    //
    // Default: `"ConfigMap"`
    withResourceType(resourceType): { serverDefinitions+: { resourceType: resourceType } },
    // Inline server definitions (ignore if you point to an existing resource) You can use Helm templates here, e.g. Host: "{{ .Values.example.host }}"
    withServers(servers): { serverDefinitions+: { servers: servers } },
    // Set to true to put raw JSON under `stringData` (handy for dry-runs/debug) Leave false to keep the default base-64 in `data`
    //
    // Default: `false`
    withUseStringData(useStringData): { serverDefinitions+: { useStringData: useStringData } },
  },
  // Service configuration
  service: {
    // Special annotations at the service level, e.g. this will set vnet internal IPs rather than public IPs
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // Special annotations at the service level, e.g. this will set vnet internal IPs rather than public IPs
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // Default: `""`
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // Default: `80`
    withPort(port): { service+: { port: port } },
    // Default: `"http"`
    withPortName(portName): { service+: { portName: portName } },
    // Defaults to the container port named by portName, which follows containerPorts.http
    //
    // Default: `""`
    withTargetPort(targetPort): { service+: { targetPort: targetPort } },
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  // Pod Service Account
  serviceAccount: {
    // Annotations to add to the service account
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Annotations to add to the service account
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Opt out of API credential automounting If you don't want the kubelet to automatically mount a ServiceAccount's API credentials, you can opt out of the default behavior
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Specifies whether a service account should be created
    //
    // Default: `false`
    withCreate(create): { serviceAccount+: { create: create } },
    // The name of the service account to use If not set and create is true, a name is generated using the fullname template
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  startupProbe: {
    // Default: `18`
    withFailureThreshold(failureThreshold): { startupProbe+: { failureThreshold: failureThreshold } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { startupProbe+: { periodSeconds: periodSeconds } },
  },
  // Chart test configuration
  test: {
    // Container Security context for test-connection Pod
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
    // Container image for test-connection.yaml
    image: {
      // Default: `"docker.io"`
      withRegistry(registry): { test+: { image+: { registry: registry } } },
      // Default: `"busybox"`
      withRepository(repository): { test+: { image+: { repository: repository } } },
      // Default: `"1.38.0"`
      withTag(tag): { test+: { image+: { tag: tag } } },
    },
    // Security context for test-connection Pod
    securityContext: {
      // Default: `5051`
      withFsGroup(fsGroup): { test+: { securityContext+: { fsGroup: fsGroup } } },
      // Default: `5051`
      withRunAsGroup(runAsGroup): { test+: { securityContext+: { runAsGroup: runAsGroup } } },
      // Default: `5051`
      withRunAsUser(runAsUser): { test+: { securityContext+: { runAsUser: runAsUser } } },
    },
    // Container Security context for test-connection Pod
    withContainerSecurityContext(containerSecurityContext): { test+: { containerSecurityContext: containerSecurityContext } },
    // Container Security context for test-connection Pod
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { test+: { containerSecurityContext+: containerSecurityContext } },
    // Default: `true`
    withEnabled(enabled): { test+: { enabled: enabled } },
    // When Helm deletes the test Pod. hook-succeeded removes it before `helm test --logs` can read it; use before-hook-creation to keep it
    //
    // Default: `"hook-succeeded"`
    withHookDeletePolicy(hookDeletePolicy): { test+: { hookDeletePolicy: hookDeletePolicy } },
    // Container image for test-connection.yaml
    withImage(image): { test+: { image: image } },
    // Container image for test-connection.yaml
    //
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { test+: { image+: image } },
    // Resources request/limit for test-connection Pod
    withResources(resources): { test+: { resources: resources } },
    // Resources request/limit for test-connection Pod
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { test+: { resources+: resources } },
    // Security context for test-connection Pod
    withSecurityContext(securityContext): { test+: { securityContext: securityContext } },
    // Security context for test-connection Pod
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { test+: { securityContext+: securityContext } },
  },
  // Required to be enabled pre pgAdmin4 4.16 release, to set the ACL on /var/lib/pgadmin
  volumePermissions: {
    // If true, enables an InitContainer to set permissions on /var/lib/pgadmin
    //
    // Default: `false`
    withEnabled(enabled): { VolumePermissions+: { enabled: enabled } },
  },
  // Pod affinity
  withAffinity(affinity): { affinity: affinity },
  // Pod affinity
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Deployment annotations
  withAnnotations(annotations): { annotations: annotations },
  // Deployment annotations
  //
  // **Note:** This function merges passed data with existing values
  withAnnotationsMixin(annotations): { annotations+: annotations },
  // Deployment arguments override
  withArgs(args): { args: if std.isArray(v=args) then args else [args] },
  // Deployment arguments override
  //
  // **Note:** This function appends passed data to existing values
  withArgsMixin(args): { args+: if std.isArray(v=args) then args else [args] },
  // Horizontal Pod Autoscaling
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // Horizontal Pod Autoscaling
  //
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  // Add labels to all the deployed resources
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Add labels to all the deployed resources
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Container port configuration
  withContainerPorts(containerPorts): { containerPorts: containerPorts },
  // Container port configuration
  //
  // **Note:** This function merges passed data with existing values
  withContainerPortsMixin(containerPorts): { containerPorts+: containerPorts },
  // Container security context See the README "Hardening" section for restricted Pod Security settings
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // Container security context See the README "Hardening" section for restricted Pod Security settings
  //
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  // Update pod DNS Config
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // Update pod DNS Config
  //
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  // Pod DNS Policy
  //
  // Default: `""`
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  // pgAdmin4 startup configuration Values in here get injected as environment variables Chart reinstall needed to apply changes
  withEnv(env): { env: env },
  // pgAdmin4 startup configuration Values in here get injected as environment variables Chart reinstall needed to apply changes
  //
  // **Note:** This function merges passed data with existing values
  withEnvMixin(env): { env+: env },
  // Additional environment variables
  withEnvVarsExtra(envVarsExtra): { envVarsExtra: if std.isArray(v=envVarsExtra) then envVarsExtra else [envVarsExtra] },
  // Additional environment variables
  //
  // **Note:** This function appends passed data to existing values
  withEnvVarsExtraMixin(envVarsExtra): { envVarsExtra+: if std.isArray(v=envVarsExtra) then envVarsExtra else [envVarsExtra] },
  // Additional environment variables from ConfigMaps
  withEnvVarsFromConfigMaps(envVarsFromConfigMaps): { envVarsFromConfigMaps: if std.isArray(v=envVarsFromConfigMaps) then envVarsFromConfigMaps else [envVarsFromConfigMaps] },
  // Additional environment variables from ConfigMaps
  //
  // **Note:** This function appends passed data to existing values
  withEnvVarsFromConfigMapsMixin(envVarsFromConfigMaps): { envVarsFromConfigMaps+: if std.isArray(v=envVarsFromConfigMaps) then envVarsFromConfigMaps else [envVarsFromConfigMaps] },
  // Additional environment variables from Secrets
  withEnvVarsFromSecrets(envVarsFromSecrets): { envVarsFromSecrets: if std.isArray(v=envVarsFromSecrets) then envVarsFromSecrets else [envVarsFromSecrets] },
  // Additional environment variables from Secrets
  //
  // **Note:** This function appends passed data to existing values
  withEnvVarsFromSecretsMixin(envVarsFromSecrets): { envVarsFromSecrets+: if std.isArray(v=envVarsFromSecrets) then envVarsFromSecrets else [envVarsFromSecrets] },
  // Name of existing secret to use for default pgadmin credentials env.password will be ignored and picked up from this secret
  //
  // Default: `""`
  withExistingSecret(existingSecret): { existingSecret: existingSecret },
  // Additional config maps to be mounted inside a container Can be used to map config maps for sidecar as well
  withExtraConfigmapMounts(extraConfigmapMounts): { extraConfigmapMounts: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] },
  // Additional config maps to be mounted inside a container Can be used to map config maps for sidecar as well
  //
  // **Note:** This function appends passed data to existing values
  withExtraConfigmapMountsMixin(extraConfigmapMounts): { extraConfigmapMounts+: if std.isArray(v=extraConfigmapMounts) then extraConfigmapMounts else [extraConfigmapMounts] },
  // Specify additional containers in extraContainers For example, to add an authentication proxy to a pgadmin4 pod
  //
  // Default: `""`
  withExtraContainers(extraContainers): { extraContainers: extraContainers },
  // List of extra manifests to deploy
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // List of extra manifests to deploy
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Additional InitContainers to initialize the pod
  //
  // Default: `""`
  withExtraInitContainers(extraInitContainers): { extraInitContainers: extraInitContainers },
  // Additional secret mounts to be mounted inside a container
  withExtraSecretMounts(extraSecretMounts): { extraSecretMounts: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] },
  // Additional secret mounts to be mounted inside a container
  //
  // **Note:** This function appends passed data to existing values
  withExtraSecretMountsMixin(extraSecretMounts): { extraSecretMounts+: if std.isArray(v=extraSecretMounts) then extraSecretMounts else [extraSecretMounts] },
  // Additional volumes to be mounted inside a container
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Additional volumes to be mounted inside a container
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Additional volumes to be added to the deployment
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Additional volumes to be added to the deployment
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Override the full resource name
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // Global image configuration
  withGlobal(global): { global: global },
  // Global image configuration
  //
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // Pod HostAliases
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // Pod HostAliases
  //
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // HTTP route configuration
  withHttpRoute(httpRoute): { httpRoute: httpRoute },
  // HTTP route configuration
  //
  // **Note:** This function merges passed data with existing values
  withHttpRouteMixin(httpRoute): { httpRoute+: httpRoute },
  // pgAdmin4 container image
  withImage(image): { image: image },
  // pgAdmin4 container image
  //
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Optionally specify an array of imagePullSecrets Secrets must be manually created in the namespace
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Optionally specify an array of imagePullSecrets Secrets must be manually created in the namespace
  //
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Ingress configuration
  withIngress(ingress): { ingress: ingress },
  // Ingress configuration
  //
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  // Init container configuration
  withInit(init): { init: init },
  // Init container configuration
  //
  // **Note:** This function merges passed data with existing values
  withInitMixin(init): { init+: init },
  // Istio ingress configuration Use Istio Gateway and VirtualService instead of Ingress
  withIstioIngress(istioIngress): { istioIngress: istioIngress },
  // Istio ingress configuration Use Istio Gateway and VirtualService instead of Ingress
  //
  // **Note:** This function merges passed data with existing values
  withIstioIngressMixin(istioIngress): { istioIngress+: istioIngress },
  // pgAdmin4 health check probe configuration
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // pgAdmin4 health check probe configuration
  //
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // Override the chart name used in resource names and labels
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // The name of the Namespace to deploy If not set, .Release.Namespace is used
  withNamespace(namespace): { namespace: namespace },
  // Network policy configuration
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // Network policy configuration
  //
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  // Node labels for pgAdmin4 pod assignment
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node labels for pgAdmin4 pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  // Persistent volume configuration
  withPersistentVolume(persistentVolume): { persistentVolume: persistentVolume },
  // Persistent volume configuration
  //
  // **Note:** This function merges passed data with existing values
  withPersistentVolumeMixin(persistentVolume): { persistentVolume+: persistentVolume },
  // pgpass file for database connections, read from an existing Secret An init container copies it into the pod with mode 0600, which libpq requires and a Secret mount can't provide, and the chart sets PGPASSFILE to the copy unless env.pgpassfile is set
  withPgpass(pgpass): { pgpass: pgpass },
  // pgpass file for database connections, read from an existing Secret An init container copies it into the pod with mode 0600, which libpq requires and a Secret mount can't provide, and the chart sets PGPASSFILE to the copy unless env.pgpassfile is set
  //
  // **Note:** This function merges passed data with existing values
  withPgpassMixin(pgpass): { pgpass+: pgpass },
  // Pod annotations
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Pod annotations
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // PodDisruptionBudget for voluntary disruptions such as node drains With a single replica, minAvailable: 1 blocks drains until you scale up
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // PodDisruptionBudget for voluntary disruptions such as node drains With a single replica, minAvailable: 1 blocks drains until you scale up
  //
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  // Pod labels
  withPodLabels(podLabels): { podLabels: podLabels },
  // Pod labels
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  // Pre-load pgAdmin4 with user preferences This mounts a preferences.json file to override default UI settings such as themes, display options, or query tool behavior
  withPreferences(preferences): { preferences: preferences },
  // Pre-load pgAdmin4 with user preferences This mounts a preferences.json file to override default UI settings such as themes, display options, or query tool behavior
  //
  // **Note:** This function merges passed data with existing values
  withPreferencesMixin(preferences): { preferences+: preferences },
  // Priority class name for pod scheduling
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // Number of pgAdmin4 replicas
  //
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  // Resource limits and requests We usually recommend not to specify default resources and to leave this as a conscious choice for the user. This also increases chances charts run on environments with little resources, such as Minikube. If you do want to specify resources, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'resources:' You might also want to increase failure threshold value in startup probe configuration to allow the container to start successfully on CPU limited environments
  withResources(resources): { resources: resources },
  // Resource limits and requests We usually recommend not to specify default resources and to leave this as a conscious choice for the user. This also increases chances charts run on environments with little resources, such as Minikube. If you do want to specify resources, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'resources:' You might also want to increase failure threshold value in startup probe configuration to allow the container to start successfully on CPU limited environments
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // The number of old history to retain to allow rollback
  //
  // Default: `10`
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  // Name of key in existing secret to use for default pgadmin credentials Only used when existingSecret is set
  withSecretKeys(secretKeys): { secretKeys: secretKeys },
  // Name of key in existing secret to use for default pgadmin credentials Only used when existingSecret is set
  //
  // **Note:** This function merges passed data with existing values
  withSecretKeysMixin(secretKeys): { secretKeys+: secretKeys },
  // Security context to be added to pgAdmin4 pods
  withSecurityContext(securityContext): { securityContext: securityContext },
  // Security context to be added to pgAdmin4 pods
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  // Pre-load pgAdmin4 with servers at first start-up Servers are imported only the first time the config DB is created
  withServerDefinitions(serverDefinitions): { serverDefinitions: serverDefinitions },
  // Pre-load pgAdmin4 with servers at first start-up Servers are imported only the first time the config DB is created
  //
  // **Note:** This function merges passed data with existing values
  withServerDefinitionsMixin(serverDefinitions): { serverDefinitions+: serverDefinitions },
  // Service configuration
  withService(service): { service: service },
  // Pod Service Account
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // Pod Service Account
  //
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // Service configuration
  //
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withStartupProbe(startupProbe): { startupProbe: startupProbe },
  // **Note:** This function merges passed data with existing values
  withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
  // Strategy used to replace old Pods by new ones
  withStrategy(strategy): { strategy: strategy },
  // Strategy used to replace old Pods by new ones
  //
  // **Note:** This function merges passed data with existing values
  withStrategyMixin(strategy): { strategy+: strategy },
  // Templated pod annotations
  //
  // Default: `""`
  withTemplatedPodAnnotations(templatedPodAnnotations): { templatedPodAnnotations: templatedPodAnnotations },
  // Chart test configuration
  withTest(test): { test: test },
  // Chart test configuration
  //
  // **Note:** This function merges passed data with existing values
  withTestMixin(test): { test+: test },
  // Node tolerations for server scheduling to nodes with taints
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Node tolerations for server scheduling to nodes with taints
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Topology Spread Constraints to control how Pods are spread across your cluster
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Topology Spread Constraints to control how Pods are spread across your cluster
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Required to be enabled pre pgAdmin4 4.16 release, to set the ACL on /var/lib/pgadmin
  withVolumePermissions(volumePermissions): { VolumePermissions: volumePermissions },
  // Required to be enabled pre pgAdmin4 4.16 release, to set the ACL on /var/lib/pgadmin
  //
  // **Note:** This function merges passed data with existing values
  withVolumePermissionsMixin(volumePermissions): { VolumePermissions+: volumePermissions },
  // Workload type - Deployment or StatefulSet StatefulSet is useful for stable storage and network identity When using StatefulSet, PVCs are managed via volumeClaimTemplates
  withWorkload(workload): { workload: workload },
  // Workload type - Deployment or StatefulSet StatefulSet is useful for stable storage and network identity When using StatefulSet, PVCs are managed via volumeClaimTemplates
  //
  // **Note:** This function merges passed data with existing values
  withWorkloadMixin(workload): { workload+: workload },
  // Workload type - Deployment or StatefulSet StatefulSet is useful for stable storage and network identity When using StatefulSet, PVCs are managed via volumeClaimTemplates
  workload: {
    // Kind can be either "Deployment" or "StatefulSet"
    //
    // Default: `"Deployment"`
    withKind(kind): { workload+: { kind: kind } },
  },
}

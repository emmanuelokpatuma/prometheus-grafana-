# Platform GitOps Helm Chart

This chart installs a simple GitOps-style platform consisting of Argo CD, Prometheus, Grafana, and an example Nginx app.

## Structure
- templates/argocd: minimal Argo CD control-plane pieces
- templates/prometheus: Prometheus config, deployment, and service
- templates/grafana: Grafana deployment, service, and Prometheus datasource
- templates/sampleapp: example Nginx deployment and service

## Usage
1. Package or install directly:
   ```bash
   helm install platform ./platform-gitops
   ```
2. Override defaults as needed:
    ```bash
    helm install platform ./platform-gitops \
       --set argoCd.server.service.type=LoadBalancer \
       --set grafana.adminPassword=change-me
    ```
3. Extend Prometheus scraping by editing `prometheus.additionalScrapeConfigs` in values to add new jobs/targets (mirrors kube-prometheus-stack style snippets).
3. Check endpoints:
   - Argo CD: Service `argocd-server` in namespace `argocd`
   - Prometheus: Service `prometheus` in namespace `monitoring`
   - Grafana: Service `grafana` in namespace `monitoring` (login with the configured admin credentials)
   - Sample app: Service `sampleapp` in namespace `apps`

## Notes
- Namespaces are created per component; adjust `*.namespace` values to align with your cluster.
- The Argo CD manifest here is a lightweight demo and not a replacement for the full upstream install.

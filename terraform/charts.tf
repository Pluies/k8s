# Hash chart contents to trigger an upgrade when there are changes
locals {
  chart_hashes = {
    for chart in ["cert-manager-crds", "dns", "ssl", "web"] : chart => sha1(join("", [
      for file in fileset("${path.module}/../kube/${chart}", "**") :
      "${file}:${filesha1("${path.module}/../kube/${chart}/${file}")}"
      # exclude non-chart-related files
      if !startswith(file, "charts/") && !startswith(file, ".") && !contains([".DS_Store"], basename(file))
    ]))
  }
}

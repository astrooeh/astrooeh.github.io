#!/usr/bin/env bash
set -euo pipefail

tmp_dir="$(mktemp -d)"
tmp_override="${tmp_dir}/comments-test-override.yml"
tmp_site="${tmp_dir}/site"
fixture_suffix="${tmp_dir##*/}"
giscus_fixture="_posts/2022-01-01-giscus-comments-${fixture_suffix}.md"
disqus_fixture="_posts/2015-01-01-disqus-comments-${fixture_suffix}.md"
created_posts_dir=false

cleanup() {
  rm -f "${giscus_fixture}" "${disqus_fixture}"
  if [ "${created_posts_dir}" = true ]; then
    rmdir _posts 2>/dev/null || true
  fi
  rm -rf "${tmp_dir}"
}
trap cleanup EXIT

if [ ! -d _posts ]; then
  mkdir _posts
  created_posts_dir=true
fi

cat >"${tmp_override}" <<'YAML'
giscus:
  repo: alshedivat/al-folio
  repo_id: R_kgDOExample
  category: Comments
  category_id: DIC_kwDOExample
disqus_shortname: comments-test
external_sources: []
YAML

cat >"${giscus_fixture}" <<'YAML'
---
layout: post
title: Giscus comments integration test
permalink: /blog/2022/giscus-comments/
giscus_comments: true
---
Giscus integration fixture.
YAML

cat >"${disqus_fixture}" <<'YAML'
---
layout: post
title: Disqus comments integration test
permalink: /blog/2015/disqus-comments/
disqus_comments: true
---
Disqus integration fixture.
YAML

bundle exec jekyll build --config "_config.yml,${tmp_override}" -d "${tmp_site}" >/dev/null

giscus_page="${tmp_site}/blog/2022/giscus-comments/index.html"
disqus_page="${tmp_site}/blog/2015/disqus-comments/index.html"

grep -q 'https://giscus.app/client.js' "${giscus_page}"
if grep -q 'giscus comments misconfigured' "${giscus_page}"; then
  echo "unexpected giscus misconfiguration warning in ${giscus_page}" >&2
  exit 1
fi

grep -q 'id="disqus_thread"' "${disqus_page}"
grep -q '.disqus.com/embed.js' "${disqus_page}"

echo "comments integration checks passed"

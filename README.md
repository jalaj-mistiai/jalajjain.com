# jalajjain.com

Personal site of Jalaj Jain. Plain HTML. One list (`posts.json`) drives every index page.

## Layout

```
index.html                 home (hand-written)
assets/site.css            shared styles
posts.json                 every series and post: the single source of truth
writing/index.html         GENERATED: list of all series and posts
writing/<series>/index.html  GENERATED: series page with its parts
writing/<series>/<slug>/   one folder per post: index.html + its images (hand-written)
writing/notes/<slug>/      posts that belong to no series
feed.xml, sitemap.xml      GENERATED
scripts/                   build.py, new-post.sh, publish.sh, post-template.html
```

Never edit GENERATED files; edit `posts.json` and rebuild.

## Writing a post

```bash
# 1. start it (creates the folder and a draft entry)
./scripts/new-post.sh agent-bill part-1-read-the-bill "Read the bill before cutting it" "Where the money goes in one real case." 1

# 2. write writing/agent-bill/part-1-read-the-bill/index.html

# 3. when ready, set "draft": false for it in posts.json, then
./scripts/publish.sh "Add Agent Bill part 1"
```

Rules: a post's URL never changes once public. Drafts are hidden from lists but still reachable by URL once pushed.
New series: add an entry to `series` in posts.json (add `"url"` if it lives elsewhere).

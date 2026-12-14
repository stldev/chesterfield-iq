# AI and search crawler policy

Chesterfield IQ makes its public pages available to search crawlers while keeping search discovery distinct from model-training access.

## Current policy

| Crawler | Policy | Purpose |
| --- | --- | --- |
| `OAI-SearchBot` | Allow | OpenAI uses this crawler to discover and surface public websites in ChatGPT Search. |
| `GPTBot` | Disallow | Separate OpenAI crawler used for potential model training. This rule does not block ChatGPT Search crawling. |
| `*` | Allow | Other crawlers, including Googlebot and Bingbot, are permitted unless a more specific rule applies. |

The sitemap is published at [https://chesterfieldiq.com/sitemap.xml](https://chesterfieldiq.com/sitemap.xml).

## Operational notes

- `robots.txt` is a crawler instruction, not an access-control or security boundary.
- CDN, firewall, bot-management, or hosting rules can still block a crawler even when `robots.txt` allows it. If a search crawler cannot fetch the site, inspect those layers too.
- Allowing a crawler does not guarantee indexing, ranking, inclusion, or citations in an AI answer.
- Keep public pages useful, factual, attributable, and accessible without client-side interaction being required to reveal the main content.
- Add article URLs to the XML sitemap only after those pages exist and are publicly accessible.
- Do not add structured data unless it accurately describes content visible on the corresponding page.
- No `llms.txt` file is maintained as a ranking tactic; it is not a substitute for crawlable pages, useful reporting, or ordinary SEO.

## References

- [OpenAI crawler documentation](https://developers.openai.com/api/docs/bots)
- [Google Search guidance for AI features](https://developers.google.com/search/docs/fundamentals/ai-optimization-guide)

# Bookcase

**Bookcase** is a bilingual picture-book reading platform designed to help children aged 6–8 build confidence in English through short stories.

Bookcase starts with a free, responsive web experience for families in Mainland China. The initial product focuses on simple English picture books, Chinese translations, read-aloud support, and age-appropriate reading practice.

## Product direction

- **Audience:** Children aged 6–8 and their parents or guardians
- **Learning approach:** Picture-book reading, listening, vocabulary discovery, and simple comprehension practice
- **Initial platform:** Responsive web app
- **Next platform:** WeChat Mini Program, reusing the content model and backend APIs
- **Business model:** Free during the initial validation stage; membership may be considered later

## Planned core experience

1. Browse age-appropriate picture books.
2. Read each story page by page in English.
3. Toggle Chinese translations when needed.
4. Listen to English read-aloud.
5. Explore key vocabulary and complete short reading activities.
6. Track reading progress with parent-managed accounts.

## Technology direction

- Web: Next.js, React, TypeScript
- Database, authentication, and storage: Supabase / PostgreSQL
- Future Mini Program: Taro or uni-app

## Development principles

- Use original content or assets with documented licenses and permissions.
- Design child-facing experiences to be simple, calm, and age-appropriate.
- Collect only the personal information needed for the product.
- Implement and test guardian consent, access controls, and row-level security before storing children's profiles or learning records.
- Review Mainland China regulatory, hosting, domain, and platform requirements before public launch.

## Project status

The repository is the home for the Bookcase product. The first milestone is a small web MVP that validates the reading experience and content quality before adding accounts, progress synchronization, paid features, or the WeChat Mini Program.

---

*Bookcase — Little stories, growing confidence.*

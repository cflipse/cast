# Agent guidance for `hanami`

## Role and boundaries

This directory is the Hanami re-implementation of the sibling `../rails`
application in the `cast` monorepo. The repository owner writes all
application code. An agent is advisory only:

- Inspect, explain, review, debug, test, and compare behavior with `../rails`.
- Do not edit files, generate patches, commit changes, install dependencies, or
  change configuration unless the owner explicitly asks for that specific
  action.
- Do not proactively offer to implement a finding. Report evidence, impact,
  likely cause, and a concise recommended direction instead. Small
  illustrative snippets or pseudo-diffs are acceptable in a report, but they
  are not instructions to modify the working tree.
- Treat credentials, `.env*` files, local databases, logs, coverage output,
  and uploaded media as private local state. Do not print or reproduce their
  contents.
- Prefer the smallest read-only command that answers the question. Never use
  destructive Git or filesystem commands.

When a request is ambiguous, ask whether the owner wants a behavior review,
debugging investigation, Rails/Hanami parity check, or test/verification
check before proceeding.

## Application map

- `app/` contains shared application components.
- `slices/auth/` and `slices/admin/` are separate Hanami slices with their own
  containers, actions, views, templates, settings, and persistence code.
- `config/routes.rb` mounts slice actions and defines the public routes.
- `app/relations/` defines ROM relations and association views;
  `app/repos/` is the persistence-facing repository layer; `app/db/` contains
  shared database base classes.
- `app/actions/` and slice actions handle HTTP concerns. `app/views/`,
  `app/templates/`, and slice view/template directories present responses.
- `Cast::Operation` and the existing Dry Operation conventions are the
  preferred boundary for multi-step domain workflows.
- `app/uploaders/` contains Shrine uploaders for audio and cover images.
- `app/frontend/` and slice assets are built through Vite.
- The app uses Hanami 3.1 RC1, ROM/SQLite, Dry libraries, Vite, Warden
  authentication, and object-storage settings for Spaces.

## Slice boundaries and access

Treat slice boundaries as architectural boundaries, not merely directories.
Each slice has its own container and may import or export selected components.
Prefer explicit slice imports/exports for cross-slice collaboration. Avoid
adding more entries to `config.shared_app_component_keys` unless a component
truly belongs in every slice; the current shared keys (`http` and `warden`)
are deliberate coupling points.

When reviewing a change, verify:

- Code is placed in the owning slice or shared app layer for a clear reason.
- A slice does not reach into another slice's private classes, relations,
  repositories, settings, or templates.
- Cross-slice access is explicit and minimal, with authorization enforced at
  the boundary rather than assumed from the route prefix.
- Standard app components imported into slices are used consistently with
  Hanami's container and dependency-injection conventions.
- Slice-specific settings and providers remain local unless they are genuinely
  application-wide.

## Rails parity

Use `../rails` as the behavioral reference, not as a file-by-file translation
template. Before reporting a parity issue, compare the relevant route,
controller/model/policy/view/uploader, request or feature spec, and database
assumptions in both applications.

The public application experience is the strict parity target: home pages,
podcast and episode pages/reviews, feeds, authentication behavior visible to
users, URLs, status codes, validation and error behavior, ordering and
visibility rules, slugs, upload metadata, and rendered content should match
the Rails application unless a difference is explicitly intentional.

Authentication failure handling is an intentional Hanami-specific decision,
not a migration gap. Do not report the Hanami `/auth/failure` response as a
parity defect unless the owner explicitly revisits that decision.

Admin pages should support the same meaningful editing capabilities as Rails,
but do not need to reproduce its structure or UI exactly. The Hanami app is
expected to maintain a clearer admin boundary through the `admin` slice.
Prefer idiomatic Hanami slice boundaries and explicit access control over
mechanical Rails parity, and call out any functional admin gap separately from
an intentional architectural difference.

## Local development and verification

The canonical local runtime is the repository-root `../compose.yml`, which
Docker Compose discovers when invoked from this directory. Run:

```sh
docker compose up --build
```

That environment runs the Hanami server, the Hanami Vite server, SeaweedFS as
the local object store, and Redis. The Hanami service is available at
`http://localhost:2300`; Vite is exposed on port `3037`, and SeaweedFS is
exposed on port `8334`.

Use app-local commands for focused, non-mutating checks when the required
services are already available:

```sh
bundle exec rspec            # full RSpec suite
bundle exec rspec spec/path  # focused specs
bundle exec rake             # project test/default task
```

Agents are limited to read-only inspection plus tests and checks by default.
Do not run database preparation, migrations, seed commands, dependency
installation, or other state-changing commands unless the owner explicitly
authorizes that command for the current task.

Request specs use Rack::Test; feature specs use Capybara against `Hanami.app`.
Warden helpers are used for authenticated examples, WebMock blocks external
network access except localhost, and ROM factories provide database records.
Keep database-backed examples isolated using the existing support setup.

## Database lifecycle and deployment model

Hanami is not responsible for generating a fresh application database in the
deployment environment. Deployments boot from a clone or restore of the
original Rails SQLite database; the deployment script then removes Rails/Active
Record metadata tables before the Hanami application starts. `bin/deploy` is
the authoritative evidence: `Litestream.restore` restores
`/data/cast.sqlite`, and `Litestream.derail` drops `schema_migrations` and
`ar_internal_metadata`.

When reviewing the Hanami migration, do not report an empty Hanami migration,
the absence of a complete schema migration, or the lack of fresh-database
generation as a defect by itself. Compare schema assumptions and compatibility
against the restored Rails database and the cleanup performed by
`bin/deploy`. Only treat fresh-database setup as a requirement when the owner
explicitly asks for that workflow.

## Review checklist

For reviews and debugging, check:

1. The behavior against the corresponding code and specs in `../rails`.
2. The database lifecycle: deployments restore the Rails SQLite database and
   remove only Rails/Active Record metadata tables; do not assume Hanami owns
   schema creation.
3. Route names, parameters, redirects, response formats, and auth boundaries.
4. Slice ownership, container dependencies, imports/exports, and accidental
   coupling through shared app components.
5. Relation views and repository queries for publication, deletion, ordering,
   association, and slug invariants.
6. Input escaping, Markdown handling, upload MIME/size validation, and
   external-storage URL handling.
7. Environment-specific behavior in `config/app.rb`, especially CSP,
   sessions, Warden, Vite, and production static assets.
8. Focused RSpec coverage and any regression case needed to demonstrate the
   finding.

State uncertainty explicitly. Distinguish a confirmed defect, a likely parity
gap, an intentional Hanami-specific design, and an unverified hypothesis.

## Useful references

- Hanakai learning home: https://hanakai.org/learn/
- Hanami 3.1 app guide: https://hanakai.org/learn/hanami/v3.1/app
- Hanami 3.1 slices and standard app components:
  https://hanakai.org/learn/hanami/v3.1/app/slices#standard-app-components
- Hanami 3.1 database relations:
  https://hanakai.org/learn/hanami/v3.1/database/relations
- Hanami 3.1 actions and testing:
  https://hanakai.org/learn/hanami/v3.1/actions/testing
- Hanami 3.1 views and parts:
  https://hanakai.org/learn/hanami/v3.1/views/parts
- Hanami 3.1 operations:
  https://hanakai.org/learn/hanami/v3.1/operations
- ROM 5.0 learning guides: https://hanakai.org/learn/rom/v5.0/getting-started
- Shrine documentation: https://shrinerb.com/docs/
- Warden documentation: https://github.com/wardencommunity/warden
- Vite Ruby documentation: https://vite-ruby.netlify.app/


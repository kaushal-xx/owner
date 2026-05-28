# Owner Rental Property SaaS

A Ruby on Rails application foundation for a low-budget, multi-tenant rental property management SaaS.

The app is designed for property owners who manage multiple rental properties, units, renters, inventory, move-in/move-out inspections, documents, service requests, service charges, invoices, payments, and reminders.

## Current foundation

- Rails 8 with PostgreSQL
- Owner signup and authentication
- Account-based multi-tenancy foundation
- Dashboard starter page
- Active Storage for image/document uploads
- Domain models for properties, units, renters, leases, inspections, service charges, maintenance requests, invoices, and payments

See [`docs/proposal.md`](docs/proposal.md) for the product proposal and roadmap.

## Development setup

```bash
bundle install
bin/rails db:prepare
bin/rails server
```

If bundler cannot write to system gems, install locally:

```bash
bundle config set path vendor/bundle
bundle install
```

## Testing and checks

```bash
bin/rails test
bin/rails zeitwerk:check
bin/rubocop
```

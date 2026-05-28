# Rental Property Owner SaaS Proposal

## Product goal

Build a low-budget, multi-tenant rental property management application for property owners and small property businesses. Each owner can manage multiple properties, units, renters, rental agreements, inspections, documents, billing, service charges, maintenance requests, and reminders from one mobile-friendly web application.

In the application language:

- **Account** means the owner or property business using the software.
- **Renter** means the person living in or renting a unit.

This naming avoids confusion with multi-tenant software architecture.

## Recommended approach

Start with a Ruby on Rails monolith using PostgreSQL and a responsive web/PWA interface. This is the lowest-cost way to support desktop and mobile users immediately while keeping a clean API path for future iOS and Android React Native apps.

### Why this approach fits a limited budget

- One backend and one deployable app to maintain.
- Responsive web works on mobile browsers before native apps are funded.
- Rails includes mature support for authentication, file uploads, emails, background jobs, and database-backed business workflows.
- PostgreSQL with shared-schema multi-tenancy is cost-efficient for early SaaS.

## Core MVP modules

### 1. Owner account and team access

Owners sign up, create an account, and later invite managers, staff, or accountants.

Initial roles:

- Owner
- Manager
- Staff
- Accountant

### 2. Property and unit management

Owners can add properties and rental units.

Property examples:

- Apartment building
- House
- Commercial shop
- Mixed-use property

Unit examples:

- Room
- Flat
- Shop
- Floor

### 3. Renter and lease management

Owners can store renter details, documents, lease dates, deposit amount, rent amount, and billing cycle.

Supported billing cycles:

- Monthly
- Quarterly
- Yearly

### 4. Room, item, and inventory tracking

Before giving rent, owners add rooms and items provided with the unit.

Examples:

- Room, hall, bathroom, kitchen, balcony
- Lights, fans, beds, almiras, AC, TV, curtains
- Furniture, appliances, electrical fixtures, plumbing items

Each item stores quantity, condition, notes, and photos.

### 5. Move-in and move-out inspection reports

The owner can create an inspection report with photos before handover. The renter reviews and approves the report so they cannot later deny what was provided or the condition at move-in.

Approval data can include:

- Approved by name
- Date/time
- IP address
- Digital signature or signature image
- Renter notes or disputes

### 6. Maintenance and service requests

Renters or owners can create requests for issues such as:

- Extra water in summer
- Fan/AC repair
- Plumbing
- Electricity
- Cleaning
- Furniture repair
- Appliance repair

Each request can include photos, priority, status, owner notes, and chargeable amount.

### 7. Service charges and billing

Owners can add recurring or one-time charges, then include them in invoices.

Examples:

- Rent
- Maintenance
- Parking
- Internet
- Extra summer water
- Repair charges
- Cleaning charges

### 8. Documents and image uploads

Use Rails Active Storage for:

- Property photos
- Unit photos
- Item photos
- Inspection photos
- Renter identity documents
- Lease documents
- Repair request photos
- Payment receipts

Production storage can start with a low-cost object store such as Cloudflare R2, DigitalOcean Spaces, or S3-compatible storage.

### 9. Notifications and reminders

Start with email and in-app reminders. Add SMS and WhatsApp later through official providers such as Twilio, Gupshup, 360dialog, or MessageBird.

Reminder examples:

- Rent due soon
- Rent overdue
- Lease expiring
- Request status changed
- Inspection awaiting renter approval
- Payment received

## Initial technical design

- Ruby on Rails 8
- PostgreSQL
- Rails authentication
- Active Storage for uploads
- Shared database multi-tenancy using `account_id`
- Responsive web UI first
- Future JSON API for React Native iOS/Android apps

## Data model started in this repository

The initial development foundation includes:

- `Account`
- `User`
- `AccountMembership`
- `Property`
- `Unit`
- `Room`
- `InventoryItem`
- `Renter`
- `Lease`
- `InspectionReport`
- `InspectionItem`
- `ServiceCharge`
- `MaintenanceRequest`
- `Invoice`
- `InvoiceItem`
- `Payment`

## Suggested development order

1. Owner signup/login and account dashboard
2. Properties and units CRUD
3. Renters and leases CRUD
4. Room/item inventory with image upload
5. Move-in inspection report and renter approval
6. Maintenance requests with images
7. Invoices, service charges, and payment tracking
8. Email reminders
9. PWA polish and mobile-friendly UX
10. WhatsApp/SMS integration
11. React Native mobile apps when budget allows

## Future mobile plan

When the web MVP has product-market validation, build React Native apps for iOS and Android. The Rails app should expose JSON API endpoints for mobile authentication, dashboard data, inspections, requests, billing, and notifications.

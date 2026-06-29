# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Workspace layout

This is a multi-root workspace with three independent projects:

| Path | Stack | Purpose |
|------|-------|---------|
| `/Users/avaz/StudioProjects/claude_testing` | Flutter / Dart | Mobile app (primary working dir). Currently the default Flutter counter scaffold — no custom code yet. |
| `/Users/avaz/Desktop/laravels/tstripe-backend` | Laravel 12 / PHP 8.2 | REST backend for a `tstripe` shopping app: Sanctum auth + Stripe cart checkout. |
| `/Users/avaz/Desktop/laravels/ws-chat` | Laravel 12 / PHP 8.2 | Realtime chat backend: Sanctum auth + Laravel Reverb (Pusher-protocol WebSockets). |

The two backends are not in the Flutter repo's git history; each `tstripe-backend` and `ws-chat` is its own git repo. They are meant to be consumed by separate Flutter front-ends.

---

## Flutter app (`claude_testing`)

Dart SDK `^3.12.2`. Lints via `flutter_lints` (`analysis_options.yaml`). Note `lib/main.dart` uses Dart 3.12 dot-shorthand syntax (e.g. `.fromSeed(...)`, `.center`), which requires the matching SDK.

The repo currently holds only the default counter scaffold (`lib/main.dart`), but **[`AI_INSTRUCTIONS.md`](AI_INSTRUCTIONS.md) is the authoritative architecture spec** — read it in full before writing any Flutter code. It also sets a **token-economy rule**: be concise, no preamble/filler/self-summaries; output only code, brief status, blockers, or decisions needing input.

```bash
flutter pub get                 # install deps
flutter run                     # run on a connected device/emulator
flutter analyze                 # static analysis / lint
dart format .                   # format
flutter test                    # run all tests
flutter test test/widget_test.dart            # single test file
flutter test --plain-name "substring"         # single test by name
flutter build apk / ios / web   # release builds
dart run build_runner build --delete-conflicting-outputs && dart format lib/   # codegen (Freezed/Drift/JSON)
```

### Architecture conventions (from `AI_INSTRUCTIONS.md`)

Load-bearing rules — see the spec for full detail and code templates:

- **Folder layout.** Only `lib/main.dart` lives directly under `lib/`. Everything else goes under `lib/src/`, split into `common/` (shared db, router, models, widgets, utils) and `feature/` (one folder per feature). Never put feature code directly under `lib/src/`.
- **One-way layer dependency:** `widgets → controller → data (repository)`. Widgets (incl. `StatefulWidget` states, `InheritedWidget` scopes, `ChangeNotifier` data controllers) must **never** reference a `Repository` — all data access goes through the controller.
- **Feature split by independent UI state machine.** A list/screen, its create/update form, its delete dialog, and a by-id loader are each separate features (`example`, `example_creation`, `example_deletion`, `example_by_id`) because each needs its own `inProgress/completed/error` state. Group by domain concern, not function count.
- **State management = Freezed `sealed` state + `StateController`.** Use `SequentialControllerHandler` for load/watch, `DroppableControllerHandler` for mutations. **No** Provider/Riverpod/Bloc/GetX/MobX for widget UI state — local UI state uses a `ChangeNotifier` data controller observed via `ListenableBuilder` (not `ValueListenableBuilder`).
- **Config widget owns controller lifecycle** (create in `initState`, dispose in `dispose`), exposes it via an `InheritedWidget` `…Scope`, and provides static `open()`/`show()` factories. Mobile nav uses `Navigator.push(MaterialPageRoute(...))`; desktop uses `DesktopController.setModule(...)`. Responsive selection via `context.screenSizeMaybeWhen(...)` with `widgets/desktop/` + `widgets/mobile/`.
- **DI** through `Dependencies.of(context)`; repositories are `abstract interface class IExampleRepository` with constructor-injected impls; controllers receive repo interfaces by constructor.
- **Models** are `@immutable` with final fields; `copyWith` uses `ValueGetter<T?>?` for nullable fields; JSON parsing lives in `models/*_json_converter.dart` with tolerant numeric parsing, never scattered in widgets.
- **Streams from repositories must always close** (`onListen`/`onCancel`, an `async` wrapper with `finally`, or `Stream.value/fromFuture`). A bare `StreamController.stream` with no close path is wrong.
- **Localization is mandatory** for visible text: add keys to both `intl_en.arb` and `intl_ru.arb`, use `Localization.of(context).key`; never edit generated files.
- **Run codegen** (`build_runner`) after touching anything with `@freezed`, `part '*.freezed.dart'`/`*.g.dart`, Drift tables, or JSON annotations. Never hand-edit `*.freezed.dart`, `*.g.dart`, `*.gen.dart`, or generated localization.

---

## Laravel backends (shared conventions)

Both backends are stock Laravel 12 skeletons (PHP 8.2+, Composer). They share identical tooling:

```bash
composer install                # install deps
cp .env.example .env && php artisan key:generate   # first-time setup
php artisan migrate             # apply migrations (SQLite db at database/database.sqlite)
composer dev                    # serve + queue + pail logs + vite, all at once (concurrently)
php artisan serve               # HTTP API only
composer test                   # config:clear then artisan test (PHPUnit)
php artisan test --filter=TestName        # single test
./vendor/bin/pint               # format (Laravel Pint)
```

Both use **Sanctum bearer-token auth** (not session cookies): protected routes sit behind `auth:sanctum`, and the `User` model has `HasApiTokens`. All app routes live in `routes/api.php`. Database is SQLite by default; the committed `.env` may point elsewhere (tstripe docs reference MySQL/XAMPP).

---

## tstripe-backend architecture

Read [`EXPLANATION.md`](../../Desktop/laravels/tstripe-backend/EXPLANATION.md) first — it is the authoritative design doc (why the backend exists, auth flow, checkout logic, webhooks).

Core idea: the Stripe **secret key never leaves the server**. The Flutter app only ever receives a `client_secret`. Two payment paths exist:

- `POST /api/create-payment` (public, legacy "no-backend test mode") — `PaymentController::createPayment`, takes a raw amount.
- `POST /api/orders/checkout` (Sanctum) — `OrderController::checkout`, the real flow.

Non-obvious behavior to preserve when editing:

- **Server computes the total.** `checkout` recomputes `totalCents` from `Product` prices × quantities; it never trusts a client-supplied amount.
- **Checkout is idempotent per user.** If the user already has a `pending` `Order`, it reuses that order and its Stripe PaymentIntent (updating the amount on Stripe if changed), rather than creating duplicates. A new intent is created only if the old one is `canceled`/`succeeded`.
- **Order status is driven by webhooks, not the checkout response.** `POST /api/webhooks/stripe` (`PaymentController::stripeWebhook`) verifies the `Stripe-Signature` against `STRIPE_WEBHOOK_SECRET`, then flips `Order.status` to `paid`/`failed` based on `payment_intent.succeeded` / `payment_intent.payment_failed`. The webhook route has **no auth middleware** by design (signature is the auth).
- **JSON response shape mirrors a raw Stripe PaymentIntent** (`id`, `client_secret`, `amount`, `currency`, `status`) so Flutter's `PaymentIntent.fromMap()` works unchanged. Keep this shape.

Models: `Order`, `PaymentIntent` (audit log of Stripe intents), `Product`, `User`. There is also a `ReconcileStripePayments` console command and a `ProductSeeder`.

Required env: `STRIPE_SECRET_KEY`, `STRIPE_WEBHOOK_SECRET` (from `stripe listen`).

---

## ws-chat architecture

Read [`SETUP.md`](../../Desktop/laravels/ws-chat/SETUP.md) and `README.md` first — they cover Reverb/Pusher concepts and the exact run steps.

Realtime chat over **Laravel Reverb** (a self-hosted Pusher-protocol WebSocket server). Requires **two processes running simultaneously**:

```bash
php artisan serve --host=0.0.0.0 --port=8000        # HTTP API
php artisan reverb:start --host=0.0.0.0 --port=8080  # WebSocket server
```

`0.0.0.0` is used so phones/tablets on the same LAN can reach it; `127.0.0.1` would be unreachable from other devices.

Channel/auth details that are easy to get wrong:

- **Broadcasting auth uses Sanctum.** `routes/api.php` calls `Broadcast::routes(['middleware' => ['auth:sanctum']])` so the `/api/broadcasting/auth` endpoint accepts bearer tokens instead of the default web-session route.
- **`channels.php` definitions omit the channel-type prefix.** Reverb/Laravel strips `presence-`/`private-` before matching. Flutter subscribes to `presence-room.{code}`, so `routes/channels.php` defines `room.{code}`. The callback returning an **array** (`{id, name}`) makes it a presence channel (live member list + `member_added`/`member_removed`); returning `true/false` would make it private.
- **Events broadcast to presence channels.** `MessageSent` and `TypingEvent` (`app/Events/`) implement `ShouldBroadcast` on `PresenceChannel('room.'.$code)`. `MessageSent` uses `broadcastAs('message.sent')` and a custom `broadcastWith()` payload — the client listens by that event name, so keep name/payload in sync with the Flutter client.
- **`REVERB_APP_KEY` must match the Flutter client's `WS_KEY`.** `REVERB_APP_SECRET` is server-only (Laravel↔Reverb HMAC signing) and never sent to the client.

API surface: auth (`/api/auth/*`), rooms (`/api/rooms`, `/rooms/join`, `/rooms/{code}`), messages (`/rooms/{code}/messages`, `/typing`, `/stop-typing`). Models: `Room` (joined by `code`, many-to-many `room_user`), `Message`, `User`.

Required env: `BROADCAST_CONNECTION=reverb`, plus `REVERB_APP_ID` / `REVERB_APP_KEY` / `REVERB_APP_SECRET` / `REVERB_HOST` / `REVERB_PORT` / `REVERB_SCHEME`.

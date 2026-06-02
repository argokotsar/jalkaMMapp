# Jalka MM Ennustus

Rails + Hotwire private-liiga rakendus 2026 jalgpalli MM-i ennustusmänguks.

## Käivitamine

Host masinas pole Ruby vajalik, kui Docker töötab:

```sh
docker compose up
```

Seejärel ava `http://localhost:3000`.

Seed loob admin kasutaja:

- email: `admin@example.com`
- nimi: `Admin`

V1 login on lihtne nime/emaili põhine konto loomine. Admin saab demo-liigas invite linki jagada ja tulemusi sisestada.

## Mängu põhi

- 12 alagruppi, igas 4 tiimi.
- Enne avavilet: alagrupijärjestused, 8 kolmanda koha edasipääsejat ja maailmameister.
- Knockout: etapipõhised võitjaennustused.
- Tulemused: admini käsitsi sisestus, `source` väli jätab ruumi tulevaseks API importiks.

## Arendus

```sh
docker compose run --rm web bin/rails test
docker compose run --rm web bin/rails db:seed
```

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...

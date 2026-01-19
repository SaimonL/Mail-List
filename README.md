# Mail List

## About

Create an email list and then add emails to it.

The purpose of this project is to use Rails 8.1 with MongoDB.
The project does not use any special MongoDB features like embedding, nested attributes.
Tying to keep things simple.

This project also does not use any frontend framework to keep things simple.
It does use HAML, so I don't have to type a lot.

## Model

Un-like traditional database in Rails like PostgreSQL, MongoDB does not use migration.
You specify the fields, and indexes in the model file.
For more see the [official docs](https://www.mongodb.com/docs/mongoid/current/data-modeling/field-types/)

## Database

I am using a gem called "mongoid" which uses the file "config/mongoid.yml" to configure database instead of "database.yml".
Keep in mind that mongodb does not create a database unless you write to it first.

### Environment Variables

Environment variables that needs to be set

```shell
# optional for dev
DB_HOST=localhost:27017

# required
DB_USER=
DB_PASSWORD=
```

Currently only Development and Test is set.

### Auth

The mongodb authentication mechanism that is used in this project is "scram256".
The database itself will store the user credentials.
Make sure you set everything up properly in the mongodb server side.

### Indexes

To create indexes run the command:

```shell
bin/rails db:mongoid:create_indexes
```

For more see the [official docs](https://www.mongodb.com/docs/mongoid/current/data-modeling/indexes/)

## Test

I used Rspec to write the test.
I kept things simple by only writing model test which uses mongodb.

For more see [official docs](https://github.com/mongoid/mongoid-rspec)

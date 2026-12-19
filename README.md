# Odin Kittens

A Rails app for managing kitten records in a web interface, with JSON endpoints for reading kitten data.

## How to use

1. Install Ruby 3.4.2 and clone this repository.
2. From the project directory, run `bin/setup` to install dependencies, prepare the database, and start the development server.
3. Visit [http://localhost:3000](http://localhost:3000) to add, view, edit, or delete kittens.

To read kitten data as JSON, visit `/kittens.json` for all kittens or `/kittens/:id.json` for one kitten.

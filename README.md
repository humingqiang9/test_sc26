# humingqiang9-test_sc26

# Random Crystal Program

This is a sample Crystal program demonstrating the use of the Shard package manager.

## Prerequisites

- Crystal programming language (version >= 1.0.0)
- Shards package manager (comes with Crystal)

## Installation

1. Install dependencies using Shards:
   ```
   shards install
   ```

## Usage

Run the program:
```
crystal run random_program.cr
```

Or build and run:
```
crystal build random_program.cr -o random_program
./random_program
```

## About Shards

This project demonstrates how to use the Crystal package manager (Shards) to manage dependencies. The `shard.yml` file defines the project's metadata and dependencies.

The `shard.lock` file (generated after running `shards install`) locks the exact versions of dependencies to ensure reproducible builds.

## Files

- `random_program.cr`: Main Crystal source file
- `shard.yml`: Project configuration and dependencies
- `README.md`: This file
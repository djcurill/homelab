# homelab

Repository hosting my homelab configurations

## Setup

### direnv

We use `direnv` to manage env vars in `.env` files within subdirs. The `direnv` tool can be installed using brew.
The `.env` files are never commited to source control.

In the project root dir, run:

```bash
direnv allow
```

Directories that include a `.env.example` list what environment variables are required.

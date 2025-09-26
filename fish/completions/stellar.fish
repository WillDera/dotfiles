# Print an optspec for argparse to handle cmd's options that are independent of any subcommand.
function __fish_stellar_global_optspecs
	string join \n global config-dir= f/filter-logs= q/quiet v/verbose very-verbose list no-cache h/help V/version
end

function __fish_stellar_needs_command
	# Figure out if the current invocation already has a command.
	set -l cmd (commandline -opc)
	set -e cmd[1]
	argparse -s (__fish_stellar_global_optspecs) -- $cmd 2>/dev/null
	or return
	if set -q argv[1]
		# Also print the command, so this can be used to figure out what it is.
		echo $argv[1]
		return 1
	end
	return 0
end

function __fish_stellar_using_subcommand
	set -l cmd (__fish_stellar_needs_command)
	test -z "$cmd"
	and return 1
	contains -- $cmd[1] $argv
end

complete -c stellar -n "__fish_stellar_needs_command" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_needs_command" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_needs_command" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_needs_command" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_needs_command" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_needs_command" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_needs_command" -l list -d 'List installed plugins. E.g. `stellar-hello`'
complete -c stellar -n "__fish_stellar_needs_command" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_needs_command" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c stellar -n "__fish_stellar_needs_command" -s V -l version -d 'Print version'
complete -c stellar -n "__fish_stellar_needs_command" -f -a "contract" -d 'Tools for smart contract developers'
complete -c stellar -n "__fish_stellar_needs_command" -f -a "events" -d 'Watch the network for contract events'
complete -c stellar -n "__fish_stellar_needs_command" -f -a "keys" -d 'Create and manage identities including keys and addresses'
complete -c stellar -n "__fish_stellar_needs_command" -f -a "network" -d 'Start and configure networks'
complete -c stellar -n "__fish_stellar_needs_command" -f -a "snapshot" -d 'Download a snapshot of a ledger from an archive'
complete -c stellar -n "__fish_stellar_needs_command" -f -a "tx" -d 'Sign, Simulate, and Send transactions'
complete -c stellar -n "__fish_stellar_needs_command" -f -a "xdr" -d 'Decode and encode XDR'
complete -c stellar -n "__fish_stellar_needs_command" -f -a "completion" -d 'Print shell completion code for the specified shell'
complete -c stellar -n "__fish_stellar_needs_command" -f -a "cache" -d 'Cache for transactions and contract specs'
complete -c stellar -n "__fish_stellar_needs_command" -f -a "version" -d 'Print version information'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "asset" -d 'Utilities to deploy a Stellar Asset Contract or get its id'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "alias" -d 'Utilities to manage contract aliases'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "bindings" -d 'Generate code client bindings for a contract'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "build" -d 'Build a contract from source'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "extend" -d 'Extend the time to live ledger of a contract-data ledger entry'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "deploy" -d 'Deploy a wasm contract'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "fetch" -d 'Fetch a contract\'s Wasm binary'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "id" -d 'Generate the contract id for a given contract or asset'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "info" -d 'Access info about contracts'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "init" -d 'Initialize a Soroban project with an example contract'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "inspect" -d 'Inspect a WASM file listing contract functions, meta, etc'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "install" -d 'Install a WASM file to the ledger without creating a contract instance'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "invoke" -d 'Invoke a contract function'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "optimize" -d 'Optimize a WASM file'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "read" -d 'Print the current value of a contract-data ledger entry'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and not __fish_seen_subcommand_from asset alias bindings build extend deploy fetch id info init inspect install invoke optimize read restore" -f -a "restore" -d 'Restore an evicted value for a contract-data legder entry'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from asset" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from asset" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from asset" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from asset" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from asset" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from asset" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from asset" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from asset" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from asset" -f -a "id" -d 'Get Id of builtin Soroban Asset Contract. Deprecated, use `stellar contract id asset` instead'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from asset" -f -a "deploy" -d 'Deploy builtin Soroban Asset Contract'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from alias" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from alias" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from alias" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from alias" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from alias" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from alias" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from alias" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from alias" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from alias" -f -a "remove" -d 'Remove contract alias'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from alias" -f -a "add" -d 'Add contract alias'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from alias" -f -a "show" -d 'Show the contract id associated with a given alias'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from alias" -f -a "ls" -d 'List all aliases'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from bindings" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from bindings" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from bindings" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from bindings" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from bindings" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from bindings" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from bindings" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from bindings" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from bindings" -f -a "json" -d 'Generate Json Bindings'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from bindings" -f -a "rust" -d 'Generate Rust bindings'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from bindings" -f -a "typescript" -d 'Generate a TypeScript / JavaScript package'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -l manifest-path -d 'Path to Cargo.toml' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -l package -d 'Package to build' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -l profile -d 'Build with the specified profile' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -l features -d 'Build with the list of features activated, space or comma separated' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -l out-dir -d 'Directory to copy wasm files to' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -l all-features -d 'Build with the all features activated'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -l no-default-features -d 'Build with the default feature not activated'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -l print-commands-only -d 'Print commands to build without executing them'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from build" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l ledgers-to-extend -d 'Number of ledgers to extend the entries' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l id -d 'Contract ID to which owns the data entries. If no keys provided the Contract\'s instance will be extended' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l key -d 'Storage key (symbols only)' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l key-xdr -d 'Storage key (base64-encoded XDR)' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l wasm -d 'Path to Wasm file of contract code to extend' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l wasm-hash -d 'Path to Wasm file of contract code to extend' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l durability -d 'Storage entry durability' -r -f -a "{persistent\t'Persistent',temporary\t'Temporary'}"
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l network -d 'Name of network to use from config' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l source-account -l source -d 'Account that signs the final transaction. Alias `source`. Can be an identity (--source alice), a secret key (--source SC36…), or a seed phrase (--source "kite urban…")' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l hd-path -d 'If using a seed phrase, which hierarchical deterministic path to use, e.g. `m/44\'/148\'/{hd_path}`. Example: `--hd-path 1`. Default: `0`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l fee -d 'fee amount for transaction, in stroops. 1 stroop = 0.0000001 xlm' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l instructions -d 'Number of instructions to simulate' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l ttl-ledger-only -d 'Only print the new Time To Live ledger'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l cost -d 'Output the cost execution to stderr'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l build-only -d 'Build the transaction and only write the base64 xdr to stdout'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l sim-only -d 'Simulate the transaction and only write the base64 xdr to stdout'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from extend" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l wasm -d 'WASM file to deploy' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l wasm-hash -d 'Hash of the already installed/deployed WASM file' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l salt -d 'Custom salt 32-byte salt for the token id' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l network -d 'Name of network to use from config' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l source-account -l source -d 'Account that signs the final transaction. Alias `source`. Can be an identity (--source alice), a secret key (--source SC36…), or a seed phrase (--source "kite urban…")' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l hd-path -d 'If using a seed phrase, which hierarchical deterministic path to use, e.g. `m/44\'/148\'/{hd_path}`. Example: `--hd-path 1`. Default: `0`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l fee -d 'fee amount for transaction, in stroops. 1 stroop = 0.0000001 xlm' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l instructions -d 'Number of instructions to simulate' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l alias -d 'The alias that will be used to save the contract\'s id. Whenever used, `--alias` will always overwrite the existing contract id configuration without asking for confirmation' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l cost -d 'Output the cost execution to stderr'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l build-only -d 'Build the transaction and only write the base64 xdr to stdout'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l sim-only -d 'Simulate the transaction and only write the base64 xdr to stdout'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -s i -l ignore-checks -d 'Whether to ignore safety checks when deploying contracts'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from deploy" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from fetch" -l id -d 'Contract ID to fetch' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from fetch" -s o -l out-file -d 'Where to write output otherwise stdout is used' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from fetch" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from fetch" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from fetch" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from fetch" -l network -d 'Name of network to use from config' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from fetch" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from fetch" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from fetch" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from fetch" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from fetch" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from fetch" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from fetch" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from id" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from id" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from id" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from id" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from id" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from id" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from id" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from id" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from id" -f -a "asset" -d 'Deploy builtin Soroban Asset Contract'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from id" -f -a "wasm" -d 'Deploy normal Wasm Contract'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from info" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from info" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from info" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from info" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from info" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from info" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from info" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from info" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from info" -f -a "interface" -d 'Output the interface of a contract'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from info" -f -a "meta" -d 'Output the metadata stored in a contract'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from info" -f -a "env-meta" -d 'Output the env required metadata stored in a contract'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from init" -s w -l with-example -r -f -a "{account\t'',alloc\t'',atomic_multiswap\t'',atomic_swap\t'',auth\t'',cross_contract\t'',custom_types\t'',deep_contract_auth\t'',deployer\t'',errors\t'',eth_abi\t'',events\t'',fuzzing\t'',increment\t'',liquidity_pool\t'',logging\t'',mint-lock\t'',other_custom_types\t'',simple_account\t'',single_offer\t'',timelock\t'',token\t'',ttl\t'',upgradeable_contract\t'',workspace\t''}"
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from init" -l frontend-template -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from init" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from init" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from init" -l overwrite
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from init" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from init" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from init" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from init" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from init" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from init" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from inspect" -l wasm -d 'Path to wasm binary' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from inspect" -l output -d 'Output just XDR in base64' -r -f -a "{xdr-base64\t'XDR of array of contract spec entries',xdr-base64-array\t'Array of xdr of contract spec entries',docs\t'Pretty print of contract spec entries'}"
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from inspect" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from inspect" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from inspect" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from inspect" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from inspect" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from inspect" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from inspect" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from inspect" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l network -d 'Name of network to use from config' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l source-account -l source -d 'Account that signs the final transaction. Alias `source`. Can be an identity (--source alice), a secret key (--source SC36…), or a seed phrase (--source "kite urban…")' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l hd-path -d 'If using a seed phrase, which hierarchical deterministic path to use, e.g. `m/44\'/148\'/{hd_path}`. Example: `--hd-path 1`. Default: `0`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l fee -d 'fee amount for transaction, in stroops. 1 stroop = 0.0000001 xlm' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l instructions -d 'Number of instructions to simulate' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l wasm -d 'Path to wasm binary' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l cost -d 'Output the cost execution to stderr'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l build-only -d 'Build the transaction and only write the base64 xdr to stdout'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l sim-only -d 'Simulate the transaction and only write the base64 xdr to stdout'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -s i -l ignore-checks -d 'Whether to ignore safety checks when deploying contracts'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from install" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l id -d 'Contract ID to invoke' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l network -d 'Name of network to use from config' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l source-account -l source -d 'Account that signs the final transaction. Alias `source`. Can be an identity (--source alice), a secret key (--source SC36…), or a seed phrase (--source "kite urban…")' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l hd-path -d 'If using a seed phrase, which hierarchical deterministic path to use, e.g. `m/44\'/148\'/{hd_path}`. Example: `--hd-path 1`. Default: `0`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l fee -d 'fee amount for transaction, in stroops. 1 stroop = 0.0000001 xlm' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l instructions -d 'Number of instructions to simulate' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l send -d 'Whether or not to send a transaction' -r -f -a "{default\t'Send transaction if simulation indicates there are ledger writes, published events, or auth required, otherwise return simulation result',no\t'Do not send transaction, return simulation result',yes\t'Always send transaction'}"
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l is-view -d 'View the result simulating and do not sign and submit transaction. Deprecated use `--send=no`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l cost -d 'Output the cost execution to stderr'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l build-only -d 'Build the transaction and only write the base64 xdr to stdout'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l sim-only -d 'Simulate the transaction and only write the base64 xdr to stdout'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from invoke" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from optimize" -l wasm -d 'Path to wasm binary' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from optimize" -l wasm-out -d 'Path to write the optimized WASM file to (defaults to same location as --wasm with .optimized.wasm suffix)' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from optimize" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from optimize" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from optimize" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from optimize" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from optimize" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from optimize" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from optimize" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from optimize" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l output -d 'Type of output to generate' -r -f -a "{string\t'String',json\t'Json',xdr\t'XDR'}"
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l id -d 'Contract ID to which owns the data entries. If no keys provided the Contract\'s instance will be extended' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l key -d 'Storage key (symbols only)' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l key-xdr -d 'Storage key (base64-encoded XDR)' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l wasm -d 'Path to Wasm file of contract code to extend' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l wasm-hash -d 'Path to Wasm file of contract code to extend' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l durability -d 'Storage entry durability' -r -f -a "{persistent\t'Persistent',temporary\t'Temporary'}"
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l network -d 'Name of network to use from config' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l source-account -l source -d 'Account that signs the final transaction. Alias `source`. Can be an identity (--source alice), a secret key (--source SC36…), or a seed phrase (--source "kite urban…")' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l hd-path -d 'If using a seed phrase, which hierarchical deterministic path to use, e.g. `m/44\'/148\'/{hd_path}`. Example: `--hd-path 1`. Default: `0`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from read" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l id -d 'Contract ID to which owns the data entries. If no keys provided the Contract\'s instance will be extended' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l key -d 'Storage key (symbols only)' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l key-xdr -d 'Storage key (base64-encoded XDR)' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l wasm -d 'Path to Wasm file of contract code to extend' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l wasm-hash -d 'Path to Wasm file of contract code to extend' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l durability -d 'Storage entry durability' -r -f -a "{persistent\t'Persistent',temporary\t'Temporary'}"
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l ledgers-to-extend -d 'Number of ledgers to extend the entry' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l network -d 'Name of network to use from config' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l source-account -l source -d 'Account that signs the final transaction. Alias `source`. Can be an identity (--source alice), a secret key (--source SC36…), or a seed phrase (--source "kite urban…")' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l hd-path -d 'If using a seed phrase, which hierarchical deterministic path to use, e.g. `m/44\'/148\'/{hd_path}`. Example: `--hd-path 1`. Default: `0`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l fee -d 'fee amount for transaction, in stroops. 1 stroop = 0.0000001 xlm' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l instructions -d 'Number of instructions to simulate' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l ttl-ledger-only -d 'Only print the new Time To Live ledger'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l cost -d 'Output the cost execution to stderr'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l build-only -d 'Build the transaction and only write the base64 xdr to stdout'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l sim-only -d 'Simulate the transaction and only write the base64 xdr to stdout'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand contract; and __fish_seen_subcommand_from restore" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c stellar -n "__fish_stellar_using_subcommand events" -l start-ledger -d 'The first ledger sequence number in the range to pull events https://developers.stellar.org/docs/learn/encyclopedia/network-configuration/ledger-headers#ledger-sequence' -r
complete -c stellar -n "__fish_stellar_using_subcommand events" -l cursor -d 'The cursor corresponding to the start of the event range' -r
complete -c stellar -n "__fish_stellar_using_subcommand events" -l output -d 'Output formatting options for event stream' -r -f -a "{pretty\t'Colorful, human-oriented console output',plain\t'Human-oriented console output without colors',json\t'JSON formatted console output'}"
complete -c stellar -n "__fish_stellar_using_subcommand events" -s c -l count -d 'The maximum number of events to display (defer to the server-defined limit)' -r
complete -c stellar -n "__fish_stellar_using_subcommand events" -l id -d 'A set of (up to 5) contract IDs to filter events on. This parameter can be passed multiple times, e.g. `--id C123.. --id C456..`, or passed with multiple parameters, e.g. `--id C123 C456`' -r
complete -c stellar -n "__fish_stellar_using_subcommand events" -l topic -d 'A set of (up to 4) topic filters to filter event topics on. A single topic filter can contain 1-4 different segment filters, separated by commas, with an asterisk (`*` character) indicating a wildcard segment' -r
complete -c stellar -n "__fish_stellar_using_subcommand events" -l type -d 'Specifies which type of contract events to display' -r -f -a "{all\t'',contract\t'',system\t''}"
complete -c stellar -n "__fish_stellar_using_subcommand events" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand events" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand events" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand events" -l network -d 'Name of network to use from config' -r
complete -c stellar -n "__fish_stellar_using_subcommand events" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand events" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand events" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand events" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand events" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand events" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand events" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -f -a "add" -d 'Add a new identity (keypair, ledger, macOS keychain)'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -f -a "address" -d 'Given an identity return its address (public key)'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -f -a "fund" -d 'Fund an identity on a test network'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -f -a "generate" -d 'Generate a new identity with a seed phrase, currently 12 words'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -f -a "ls" -d 'List identities'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -f -a "rm" -d 'Remove an identity'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and not __fish_seen_subcommand_from add address fund generate ls rm show" -f -a "show" -d 'Given an identity return its private key'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from add" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from add" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from add" -l secret-key -d 'Add using `secret_key` Can provide with `SOROBAN_SECRET_KEY`'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from add" -l seed-phrase -d 'Add using 12 word seed phrase to generate `secret_key`'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from add" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from add" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from add" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from add" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from add" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from address" -l hd-path -d 'If identity is a seed phrase use this hd path, default is 0' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from address" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from address" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from address" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from address" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from address" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from address" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from address" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from address" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from fund" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from fund" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from fund" -l network -d 'Name of network to use from config' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from fund" -l hd-path -d 'If identity is a seed phrase use this hd path, default is 0' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from fund" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from fund" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from fund" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from fund" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from fund" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from fund" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from fund" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from fund" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -l seed -d 'Optional seed to use when generating seed phrase. Random otherwise' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -l hd-path -d 'When generating a secret key, which `hd_path` should be used from the original `seed_phrase`' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -l network -d 'Name of network to use from config' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -l no-fund -d 'Do not fund address'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -s s -l as-secret -d 'Output the generated identity as a secret key'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -s d -l default-seed -d 'Generate the default seed phrase. Useful for testing. Equivalent to --seed 0000000000000000'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from generate" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from ls" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from ls" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from ls" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from ls" -s l -l long
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from ls" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from ls" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from ls" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from ls" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from rm" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from rm" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from rm" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from rm" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from rm" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from rm" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from rm" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from show" -l hd-path -d 'If identity is a seed phrase use this hd path, default is 0' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from show" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from show" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from show" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from show" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from show" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from show" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from show" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand keys; and __fish_seen_subcommand_from show" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -f -a "add" -d 'Add a new network'
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -f -a "rm" -d 'Remove a network'
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -f -a "ls" -d 'List networks'
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -f -a "start" -d '⚠️ Deprecated: use `stellar container start` instead'
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -f -a "stop" -d '⚠️ Deprecated: use `stellar container stop` instead'
complete -c stellar -n "__fish_stellar_using_subcommand network; and not __fish_seen_subcommand_from add rm ls start stop container" -f -a "container" -d 'Commands to start, stop and get logs for a quickstart container'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from add" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from add" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from add" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from add" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from add" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from add" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from add" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from add" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from add" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from rm" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from rm" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from rm" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from rm" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from rm" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from rm" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from rm" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from rm" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from ls" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from ls" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from ls" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from ls" -s l -l long -d 'Get more info about the networks'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from ls" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from ls" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from ls" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from ls" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from ls" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -s d -l docker-host -d 'Optional argument to override the default docker host. This is useful when you are using a non-standard docker host path for your Docker-compatible container runtime, e.g. Docker Desktop defaults to $HOME/.docker/run/docker.sock instead of /var/run/docker.sock' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -l name -d 'Optional argument to specify the container name' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -s l -l limits -d 'Optional argument to specify the limits for the local network only' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -s p -l ports-mapping -d 'Argument to specify the `HOST_PORT:CONTAINER_PORT` mapping' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -s t -l image-tag-override -d 'Optional argument to override the default docker image tag for the given network' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -l protocol-version -d 'Optional argument to specify the protocol version for the local network only' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from start" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from stop" -s d -l docker-host -d 'Optional argument to override the default docker host. This is useful when you are using a non-standard docker host path for your Docker-compatible container runtime, e.g. Docker Desktop defaults to $HOME/.docker/run/docker.sock instead of /var/run/docker.sock' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from stop" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from stop" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from stop" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from stop" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from stop" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from stop" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from stop" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from stop" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from container" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from container" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from container" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from container" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from container" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from container" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from container" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from container" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from container" -f -a "logs" -d 'Get logs from a running network container'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from container" -f -a "start" -d 'Start a container running a Stellar node, RPC, API, and friendbot (faucet)'
complete -c stellar -n "__fish_stellar_using_subcommand network; and __fish_seen_subcommand_from container" -f -a "stop" -d 'Stop a network container started with `network container start`'
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and not __fish_seen_subcommand_from create" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and not __fish_seen_subcommand_from create" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and not __fish_seen_subcommand_from create" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and not __fish_seen_subcommand_from create" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and not __fish_seen_subcommand_from create" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and not __fish_seen_subcommand_from create" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and not __fish_seen_subcommand_from create" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and not __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and not __fish_seen_subcommand_from create" -f -a "create" -d 'Create a ledger snapshot using a history archive'
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -l ledger -d 'The ledger sequence number to snapshot. Defaults to latest history archived ledger' -r
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -l address -d 'Account or contract address to include in the snapshot' -r
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -l wasm-hash -d 'WASM hashes to include in the snapshot' -r
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -l output -d 'Format of the out file' -r -f -a "{json\t''}"
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -l out -d 'Out path that the snapshot is written to' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -l network -d 'Name of network to use from config' -r
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -l archive-url -d 'Archive URL' -r
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand snapshot; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and not __fish_seen_subcommand_from simulate hash" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand tx; and not __fish_seen_subcommand_from simulate hash" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand tx; and not __fish_seen_subcommand_from simulate hash" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and not __fish_seen_subcommand_from simulate hash" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and not __fish_seen_subcommand_from simulate hash" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and not __fish_seen_subcommand_from simulate hash" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and not __fish_seen_subcommand_from simulate hash" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and not __fish_seen_subcommand_from simulate hash" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and not __fish_seen_subcommand_from simulate hash" -f -a "simulate" -d 'Simulate a transaction envelope from stdin'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and not __fish_seen_subcommand_from simulate hash" -f -a "hash" -d 'Calculate the hash of a transaction envelope from stdin'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from simulate" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from simulate" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from simulate" -l network -d 'Name of network to use from config' -r
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from simulate" -l source-account -l source -d 'Account that signs the final transaction. Alias `source`. Can be an identity (--source alice), a secret key (--source SC36…), or a seed phrase (--source "kite urban…")' -r
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from simulate" -l hd-path -d 'If using a seed phrase, which hierarchical deterministic path to use, e.g. `m/44\'/148\'/{hd_path}`. Example: `--hd-path 1`. Default: `0`' -r
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from simulate" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from simulate" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from simulate" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from simulate" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from simulate" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from simulate" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from simulate" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from simulate" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from hash" -l rpc-url -d 'RPC server endpoint' -r
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from hash" -l network-passphrase -d 'Network passphrase to sign the transaction sent to the rpc server' -r
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from hash" -l network -d 'Name of network to use from config' -r
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from hash" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from hash" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from hash" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from hash" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from hash" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from hash" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from hash" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand tx; and __fish_seen_subcommand_from hash" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and not __fish_seen_subcommand_from types guess decode encode version" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and not __fish_seen_subcommand_from types guess decode encode version" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and not __fish_seen_subcommand_from types guess decode encode version" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and not __fish_seen_subcommand_from types guess decode encode version" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and not __fish_seen_subcommand_from types guess decode encode version" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and not __fish_seen_subcommand_from types guess decode encode version" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and not __fish_seen_subcommand_from types guess decode encode version" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and not __fish_seen_subcommand_from types guess decode encode version" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and not __fish_seen_subcommand_from types guess decode encode version" -a "types" -d 'View information about types'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and not __fish_seen_subcommand_from types guess decode encode version" -a "guess" -d 'Guess the XDR type'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and not __fish_seen_subcommand_from types guess decode encode version" -a "decode" -d 'Decode XDR'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and not __fish_seen_subcommand_from types guess decode encode version" -a "encode" -d 'Encode XDR'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and not __fish_seen_subcommand_from types guess decode encode version" -a "version" -d 'Print version information'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from types" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from types" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from types" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from types" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from types" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from types" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from types" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from types" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from types" -f -a "list"
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from types" -f -a "schema"
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from guess" -l input -r -f -a "{single\t'',single-base64\t'',stream\t'',stream-base64\t'',stream-framed\t''}"
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from guess" -l output -r -f -a "{list\t''}"
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from guess" -l certainty -d 'Certainty as an arbitrary value' -r
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from guess" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from guess" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from guess" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from guess" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from guess" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from guess" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from guess" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from guess" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from decode" -l type -d 'XDR type to decode' -r
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from decode" -l input -r -f -a "{single\t'',single-base64\t'',stream\t'',stream-base64\t'',stream-framed\t''}"
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from decode" -l output -r -f -a "{json\t'',json-formatted\t'',rust-debug\t'',rust-debug-formatted\t''}"
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from decode" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from decode" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from decode" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from decode" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from decode" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from decode" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from decode" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from decode" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from encode" -l type -d 'XDR type to encode' -r
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from encode" -l input -r -f -a "{json\t''}"
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from encode" -l output -r -f -a "{single\t'',single-base64\t''}"
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from encode" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from encode" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from encode" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from encode" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from encode" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from encode" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from encode" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from encode" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from version" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from version" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from version" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from version" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from version" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from version" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from version" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand xdr; and __fish_seen_subcommand_from version" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand completion" -l shell -d 'The shell type' -r -f -a "{bash\t'',elvish\t'',fish\t'',powershell\t'',zsh\t''}"
complete -c stellar -n "__fish_stellar_using_subcommand completion" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand completion" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand completion" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand completion" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand completion" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand completion" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand completion" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand completion" -s h -l help -d 'Print help (see more with \'--help\')'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and not __fish_seen_subcommand_from clean path actionlog" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand cache; and not __fish_seen_subcommand_from clean path actionlog" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand cache; and not __fish_seen_subcommand_from clean path actionlog" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and not __fish_seen_subcommand_from clean path actionlog" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and not __fish_seen_subcommand_from clean path actionlog" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and not __fish_seen_subcommand_from clean path actionlog" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and not __fish_seen_subcommand_from clean path actionlog" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and not __fish_seen_subcommand_from clean path actionlog" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and not __fish_seen_subcommand_from clean path actionlog" -f -a "clean" -d 'Delete the cache'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and not __fish_seen_subcommand_from clean path actionlog" -f -a "path" -d 'Show the location of the cache'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and not __fish_seen_subcommand_from clean path actionlog" -f -a "actionlog" -d 'Access details about cached actions like transactions, and simulations. (Experimental. May see breaking changes at any time.)'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from clean" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from clean" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from clean" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from clean" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from clean" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from clean" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from clean" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from clean" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from path" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from path" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from path" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from path" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from path" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from path" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from path" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from path" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from actionlog" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from actionlog" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from actionlog" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from actionlog" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from actionlog" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from actionlog" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from actionlog" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from actionlog" -s h -l help -d 'Print help'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from actionlog" -f -a "ls" -d 'List cached actions (transactions, simulations)'
complete -c stellar -n "__fish_stellar_using_subcommand cache; and __fish_seen_subcommand_from actionlog" -f -a "read" -d 'Read cached action'
complete -c stellar -n "__fish_stellar_using_subcommand version" -l config-dir -d 'Location of config directory, default is "."' -r -F
complete -c stellar -n "__fish_stellar_using_subcommand version" -s f -l filter-logs -d 'Filter logs output. To turn on `stellar_cli::log::footprint=debug` or off `=off`. Can also use env var `RUST_LOG`' -r
complete -c stellar -n "__fish_stellar_using_subcommand version" -l global -d 'Use global config'
complete -c stellar -n "__fish_stellar_using_subcommand version" -s q -l quiet -d 'Do not write logs to stderr including `INFO`'
complete -c stellar -n "__fish_stellar_using_subcommand version" -s v -l verbose -d 'Log DEBUG events'
complete -c stellar -n "__fish_stellar_using_subcommand version" -l very-verbose -l vv -d 'Log DEBUG and TRACE events'
complete -c stellar -n "__fish_stellar_using_subcommand version" -l no-cache -d 'Do not cache your simulations and transactions'
complete -c stellar -n "__fish_stellar_using_subcommand version" -s h -l help -d 'Print help'

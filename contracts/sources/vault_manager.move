module insightly::vault_manager {
    use std::signer;
    
    // Vault struct for holding staked tokens
    struct Vault has store, key {
        market_id: u64,
        total_staked: u64,
        yes_votes: u64,
        no_votes: u64,
        balance: u64,
    }
    
    // VaultManager resource
    struct VaultManager has key {
        total_managed: u64,
    }
    
    // Initialize the VaultManager
    public entry fun init_vault_manager(account: &signer) {
        let manager = VaultManager {
            total_managed: 0,
        };
        move_to(account, manager);
    }
    
    // Create a new vault for a market
    public entry fun create_vault(
        account: &signer,
        market_id: u64,
    ) {
        let vault = Vault {
            market_id,
            total_staked: 0,
            yes_votes: 0,
            no_votes: 0,
            balance: 0,
        };
        move_to(account, vault);
    }
    
    // Stake tokens on YES
    public entry fun stake_yes(
        account: &signer,
        market_id: u64,
        amount: u64,
    ) acquires Vault {
        let vault = borrow_global_mut<Vault>(signer::address_of(account));
        assert!(vault.market_id == market_id, 1);
        
        vault.yes_votes = vault.yes_votes + amount;
        vault.total_staked = vault.total_staked + amount;
        vault.balance = vault.balance + amount;
    }
    
    // Stake tokens on NO
    public entry fun stake_no(
        account: &signer,
        market_id: u64,
        amount: u64,
    ) acquires Vault {
        let vault = borrow_global_mut<Vault>(signer::address_of(account));
        assert!(vault.market_id == market_id, 1);
        
        vault.no_votes = vault.no_votes + amount;
        vault.total_staked = vault.total_staked + amount;
        vault.balance = vault.balance + amount;
    }
}

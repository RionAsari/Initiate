module insightly::reward_distributor {
    use std::signer;
    use std::vector;
    
    // Claim record
    struct ClaimRecord has store, key {
        market_id: u64,
        winner: address,
        reward_amount: u64,
        claimed: bool,
    }
    
    // RewardDistributor resource
    struct RewardDistributor has key {
        claims: vector<ClaimRecord>,
    }
    
    // Initialize the RewardDistributor
    public entry fun init_reward_distributor(account: &signer) {
        let distributor = RewardDistributor {
            claims: vector::empty(),
        };
        move_to(account, distributor);
    }
    
    // Record a reward for distribution
    public entry fun record_reward(
        account: &signer,
        market_id: u64,
        winner: address,
        reward_amount: u64,
    ) acquires RewardDistributor {
        let distributor = borrow_global_mut<RewardDistributor>(signer::address_of(account));
        
        let claim = ClaimRecord {
            market_id,
            winner,
            reward_amount,
            claimed: false,
        };
        
        vector::push_back(&mut distributor.claims, claim);
    }
    
    // Claim a reward
    public entry fun claim_reward(
        account: &signer,
        market_id: u64,
    ) acquires RewardDistributor {
        let distributor = borrow_global_mut<RewardDistributor>(signer::address_of(account));
        let i = 0;
        let claimer = signer::address_of(account);
        
        while (i < vector::length(&distributor.claims)) {
            let claim = vector::borrow_mut(&mut distributor.claims, i);
            if (claim.market_id == market_id && claim.winner == claimer && !claim.claimed) {
                claim.claimed = true;
                // Transfer reward logic would go here
                return
            };
            i = i + 1;
        };
        abort 404 // No unclaimed reward found
    }
}

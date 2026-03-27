module insightly::market_factory {
    use std::signer;
    use std::vector;
    
    // Market types
    const HIGH_RISK: u8 = 1;
    const YIELD_ONLY: u8 = 2;
    
    // Market struct
    struct Market has store, key {
        id: u64,
        group_id: u64,
        title: vector<u8>,
        description: vector<u8>,
        market_type: u8,
        creator: address,
        end_date: u64,
        min_stake: u64,
        max_stake: u64,
        resolved: bool,
        outcome: u8, // 1 for YES, 2 for NO
    }
    
    // MarketFactory resource
    struct MarketFactory has key {
        markets: vector<Market>,
        market_count: u64,
    }
    
    // Initialize the MarketFactory
    public entry fun init_market_factory(account: &signer) {
        let factory = MarketFactory {
            markets: vector::empty(),
            market_count: 0,
        };
        move_to(account, factory);
    }
    
    // Create a new market
    public entry fun create_market(
        account: &signer,
        group_id: u64,
        title: vector<u8>,
        description: vector<u8>,
        market_type: u8,
        end_date: u64,
        min_stake: u64,
        max_stake: u64,
    ) acquires MarketFactory {
        assert!(market_type == HIGH_RISK || market_type == YIELD_ONLY, 1);
        assert!(min_stake <= max_stake, 2);
        assert!(end_date > 0, 3);
        
        let factory = borrow_global_mut<MarketFactory>(signer::address_of(account));
        let market_id = factory.market_count + 1;
        
        let market = Market {
            id: market_id,
            group_id,
            title,
            description,
            market_type,
            creator: signer::address_of(account),
            end_date,
            min_stake,
            max_stake,
            resolved: false,
            outcome: 0,
        };
        
        vector::push_back(&mut factory.markets, market);
        factory.market_count = market_id;
    }
    
    // Resolve a market
    public entry fun resolve_market(
        account: &signer,
        market_id: u64,
        outcome: u8,
    ) acquires MarketFactory {
        assert!(outcome == 1 || outcome == 2, 100);
        let factory = borrow_global_mut<MarketFactory>(signer::address_of(account));
        let i = 0;
        while (i < vector::length(&factory.markets)) {
            let market = vector::borrow_mut(&mut factory.markets, i);
            if (market.id == market_id) {
                assert!(!market.resolved, 101);
                market.resolved = true;
                market.outcome = outcome;
                return
            };
            i = i + 1;
        };
        abort 404 // Market not found
    }
}

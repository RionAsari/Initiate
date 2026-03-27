#[test_only]
module insightly::market_factory_tests {
    use std::signer;
    use insightly::market_factory;
    
    #[test]
    fun test_init_market_factory() {
        let account = @0x1;
        market_factory::init_market_factory(&account);
    }
    
    #[test]
    fun test_create_market() {
        let account = @0x1;
        market_factory::init_market_factory(&account);
        
        let title = b"Will Team A win?";
        let description = b"Prediction for the game";
        
        // HIGH_RISK mode
        market_factory::create_market(
            &account,
            1,     // group_id
            title,
            description,
            1,     // HIGH_RISK
            1234567890, // end_date
            100,   // min_stake
            10000  // max_stake
        );
    }
    
    #[test]
    #[expected_failure(abort_code = 1)]
    fun test_invalid_market_type() {
        let account = @0x1;
        market_factory::init_market_factory(&account);
        
        // Should fail - invalid market type (99)
        market_factory::create_market(
            &account,
            1,
            b"Test",
            b"Test",
            99,    // Invalid type
            1234567890,
            100,
            10000
        );
    }
}

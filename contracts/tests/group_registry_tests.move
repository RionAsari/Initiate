#[test_only]
module insightly::group_registry_tests {
    use std::signer;
    use insightly::group_registry;
    
    #[test]
    fun test_init_group_registry() {
        let account = @0x1;
        group_registry::init_group_registry(&account);
    }
    
    #[test]
    fun test_create_group() {
        let account = @0x1;
        group_registry::init_group_registry(&account);
        
        let name = b"Test Group";
        let description = b"A test prediction group";
        
        group_registry::create_group(&account, name, description);
    }
}

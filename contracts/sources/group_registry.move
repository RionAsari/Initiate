module insightly::group_registry {
    use std::signer;
    use std::vector;
    
    // Group struct
    struct Group has store, key {
        id: u64,
        name: vector<u8>,
        description: vector<u8>,
        creator: address,
        members: vector<address>,
        resolver: address,
        active: bool,
    }
    
    // GroupRegistry resource
    struct GroupRegistry has key {
        groups: vector<Group>,
        group_count: u64,
    }
    
    // Initialize the GroupRegistry
    public entry fun init_group_registry(account: &signer) {
        let registry = GroupRegistry {
            groups: vector::empty(),
            group_count: 0,
        };
        move_to(account, registry);
    }
    
    // Create a new group
    public entry fun create_group(
        account: &signer,
        name: vector<u8>,
        description: vector<u8>,
    ) acquires GroupRegistry {
        let group_registry = borrow_global_mut<GroupRegistry>(signer::address_of(account));
        let group_id = group_registry.group_count + 1;
        
        let mut members = vector::empty();
        vector::push_back(&mut members, signer::address_of(account));
        
        let group = Group {
            id: group_id,
            name,
            description,
            creator: signer::address_of(account),
            members,
            resolver: signer::address_of(account),
            active: true,
        };
        
        vector::push_back(&mut group_registry.groups, group);
        group_registry.group_count = group_id;
    }
    
    // Get group by ID
    public fun get_group(registry_addr: address, group_id: u64): Group acquires GroupRegistry {
        let registry = borrow_global<GroupRegistry>(registry_addr);
        let i = 0;
        while (i < vector::length(&registry.groups)) {
            let group = vector::borrow(&registry.groups, i);
            if (group.id == group_id) {
                return *group;
            };
            i = i + 1;
        };
        abort 404 // Group not found
    }
}

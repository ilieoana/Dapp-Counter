/// Module: counter_dapp
module counter_dapp::counter_dapp;
use sui::event;
use sui::clock::Clock;
use std::u64;

const ECounterOverFlow: u64 = 0 ;

public struct Counter has key{
    id: UID,
    owner:address,
    counter:u64,
    timestamp:u64,
}

public  struct CounterCreated has copy, drop {
    owner: address,
    timestamp: u64,
}

public struct CounterIncremented has copy, drop {
    owner: address,
    new_value: u64,
}

public fun create_counter(clock: &Clock, ctx: &mut TxContext){
    let new_counter = Counter{
        id: object::new(ctx),
        owner: ctx.sender(),
        counter: 0,
        timestamp: clock.timestamp_ms()
    };

    event::emit(CounterCreated{
        owner: ctx.sender(),
        timestamp: new_counter.timestamp,
    }) ;

    transfer::transfer(new_counter, ctx.sender());
}


public fun increment(counter: &mut Counter){
    assert!(counter.counter < u64::max_value!(), ECounterOverFlow) ;
    counter.counter=counter.counter +1;
    event::emit(CounterIncremented{
        owner: counter.owner,
        new_value: counter.counter
    })
}

public fun get_value(counter: &Counter): u64{
    counter.counter
}

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions



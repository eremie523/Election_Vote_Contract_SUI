/*
/// Module: election_vote
module election_vote::election_vote;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions


module election_vote_contract::election_vote_contract; //module declaration

use std::string::String; //importing string module
use sui::clock::Clock; //importing clock module

const EVoterAlreadyRegister : u64 = 1; //error code for voter already registered
const ENotAValidVoter: u64 = 1; //error code for not a valid voter


public struct Candidate has key, store{ //struct to represent a candidate
    id: UID, //unique identifier for the candidate
    name: String, //name of the candidate
    votes: u64 //number of votes received by the candidate
}

public struct Election has key, store{ //struct to represent an election
    id: UID, //unique identifier for the election
    name: String, //name of the election
    candidates: vector<ID>, //list of candidates in the election
    start_time: Option<u64>, //start time of the election
    end_time: Option<u64>, //end time of the election
    registered_voters: vector<address>, //list of registered voters
    voted_addresses: vector<address>, //list of addresses that have voted
}

//to create a new election
public fun create_election(name: String, ctx: &mut TxContext){ //function to create a new election
    let election = Election{ //initializing a new election struct
        id: object::new(ctx), //generating a new unique identifier for the election
        name, //setting the name of the election
        candidates: vector::empty<ID>(), //initializing an empty list of candidates
        start_time: option::none<u64>(), //setting start time to none
        end_time: option::none<u64>(), //setting end time to none
        registered_voters: vector::empty<address>(), //initializing an empty list of registered voters
        voted_addresses: vector::empty<address>(), //initializing an empty list of voted addresses
    };

    transfer::public_share_object(election); //making the election object publicly shareable
}

//to register a new candidate
public fun register_candidate(election: &mut Election, name: String, ctx: &mut TxContext){ //function to register a new candidate
    let candidate = Candidate{ //initializing a new candidate struct
        id: object::new(ctx), //generating a new unique identifier for the candidate
        name, //setting the name of the candidate
        votes: 0 //initializing votes to 0
    };
    election.candidates.push_back(*candidate.id.as_inner()); //adding the candidate to the election's candidate list
    transfer::public_share_object(candidate); //making the candidate object publicly shareable
}
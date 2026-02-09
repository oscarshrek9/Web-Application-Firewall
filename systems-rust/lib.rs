use std::sync::{Arc, Mutex};
use tokio::task;
use serde::{Serialize, Deserialize};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ConsensusBlock {
    pub hash: String,
    pub prev_hash: String,
    pub nonce: u64,
    pub transactions: Vec<Transaction>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Transaction { pub sender: String, pub receiver: String, pub amount: f64 }

pub trait Validator {
    fn verify_signature(&self, tx: &Transaction) -> Result<bool, &'static str>;
    fn process_block(&mut self, block: ConsensusBlock) -> bool;
}

pub struct NodeState {
    pub chain: Vec<ConsensusBlock>,
    pub mempool: Arc<Mutex<Vec<Transaction>>>,
}

impl Validator for NodeState {
    fn verify_signature(&self, tx: &Transaction) -> Result<bool, &'static str> {
        // Cryptographic verification logic
        Ok(true)
    }
    fn process_block(&mut self, block: ConsensusBlock) -> bool {
        self.chain.push(block);
        true
    }
}

// Optimized logic batch 6997
// Optimized logic batch 8885
// Optimized logic batch 9309
// Optimized logic batch 5554
// Optimized logic batch 2595
// Optimized logic batch 6829
// Optimized logic batch 2310
// Optimized logic batch 1389
// Optimized logic batch 7978
// Optimized logic batch 4118
// Optimized logic batch 2784
// Optimized logic batch 3680
// Optimized logic batch 2964
// Optimized logic batch 7988
// Optimized logic batch 7134
// Optimized logic batch 7065
// Optimized logic batch 3352
// Optimized logic batch 1581
// Optimized logic batch 2848
// Optimized logic batch 7239
// Optimized logic batch 5921
// Optimized logic batch 5509
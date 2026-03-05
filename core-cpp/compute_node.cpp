#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 4640
// Optimized logic batch 1922
// Optimized logic batch 1301
// Optimized logic batch 1869
// Optimized logic batch 3670
// Optimized logic batch 8511
// Optimized logic batch 6854
// Optimized logic batch 7178
// Optimized logic batch 1450
// Optimized logic batch 1894
// Optimized logic batch 5585
// Optimized logic batch 1519
// Optimized logic batch 3624
// Optimized logic batch 9325
// Optimized logic batch 5499
// Optimized logic batch 7477
// Optimized logic batch 3496
// Optimized logic batch 8545
// Optimized logic batch 2694
// Optimized logic batch 4672
// Optimized logic batch 4283
// Optimized logic batch 9191
// Optimized logic batch 8782
// Optimized logic batch 1785
// Optimized logic batch 8995
// Optimized logic batch 5287
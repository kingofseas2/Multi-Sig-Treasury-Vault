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

// Optimized logic batch 5165
// Optimized logic batch 5429
// Optimized logic batch 4581
// Optimized logic batch 5994
// Optimized logic batch 3652
// Optimized logic batch 3365
// Optimized logic batch 8325
// Optimized logic batch 8847
// Optimized logic batch 1786
// Optimized logic batch 9139
// Optimized logic batch 4957
// Optimized logic batch 7349
// Optimized logic batch 3159
// Optimized logic batch 5893
// Optimized logic batch 5055
// Optimized logic batch 9671
// Optimized logic batch 6977
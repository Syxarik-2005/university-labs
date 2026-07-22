#include <iostream>
#include <vector>
#include <queue>
using namespace std;

int Time(vector<vector<int>>& times, int N, int K) {

    vector<vector<pair<int, int>>> graph(N + 1);
    for (auto& t : times) {
        graph[t[0]].push_back({ t[1],t[2] });
    }

    vector<int> time(N + 1, 1e9);
    time[K] = 0;

    priority_queue<pair<int, int>, vector<pair<int, int>>, greater<pair<int, int>>> pq;
    pq.push({ 0, K});

    while (!pq.empty()) {
        int curTime = pq.top().first;
        int node = pq.top().second;
        pq.pop();

        if (curTime > time[node]) continue;

        for (auto& neighbor : graph[node]) {
            int nextNode = neighbor.first;
            int travelTime = neighbor.second;
            int newTime = curTime + travelTime;

            if (newTime < time[nextNode]) {
                time[nextNode] = newTime;
                pq.push({ newTime, nextNode });
            }
        }
    }

    int maxTime = 0;
    for (int i = 1; i <= N; i++) {
        if (time[i] == 1e9) return -1;
        maxTime = max(maxTime, time[i]);
    }
    return maxTime;
}

int main() {
    int N, K;
    cin >> N >> K;  // Считываем количество вершин и стартовую вершину

    int numEdges;
    cin >> numEdges; // Считываем количество рёбер

    vector<vector<int>> times;
    for (int i = 0; i < numEdges; ++i) {
        int u, v, w;
        cin >> u >> v >> w; // Считываем ребро: откуда, куда, вес
        times.push_back({ u, v, w });
    }

    cout << Time(times, N, K) << endl;

}

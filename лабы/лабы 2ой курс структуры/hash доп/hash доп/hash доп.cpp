#include <iostream>
#include <fstream>
#include <string>
#include <vector>
#include <algorithm>
#include <map>
using namespace std;

typedef unsigned long long ull;
const long P = 257;
const long MOD = 1e9 + 7;

ull poly_hash(const string& s) {
    ull h = 0;
    for (char c : s) {
        h = (h * P + (unsigned char(c))) % MOD;
    }
    return h;
}

vector<ull> powers_f(int n) {
    vector<ull> p(n + 1);
    p[0] = 1;
    for (int i = 1; i <= n; i++) {
        p[i] = (p[i - 1] * P) % MOD;
    }
    return p;
}

int count_symbols(vector<pair<int, int>>& intervals) {
    if (intervals.empty()) return 0;

    sort(intervals.begin(), intervals.end());

    vector<pair<int, int>> merged;
    merged.push_back(intervals[0]);
    for (int i = 1; i < intervals.size(); ++i) {
        if (intervals[i].first <= merged.back().second + 1) {
            merged.back().second = max(merged.back().second, intervals[i].second);
        }
        else {
            merged.push_back(intervals[i]);
        }
        
    }
    int total = 0;
    for (const auto& interval : merged) {
        total += interval.second - interval.first + 1;
    }
    return total;
}

int main()
{
    setlocale(LC_ALL, "rus");
    ifstream fin("text.txt");
    string text, line;
    while (getline(fin, line)) {
        text += line + ' ';
    }
    if (!text.empty()) {
        text.pop_back();
    }
    fin.close();
    ifstream fin2("phrases.txt");
    vector<string> phrases_list;
    int max_len = 0;
    while (getline(fin2, line)) {
        phrases_list.push_back(line);
        if (line.size() > max_len) {
            max_len = line.size();
        }
    }
    fin2.close();

    if (text.empty() || phrases_list.empty()) {
        cout << "Текст или список фраз пуст " << endl;
        return 0;
    }

    map<int, map<ull, vector<string>>> grouped_phrases;
    for (const string& p : phrases_list) {
        grouped_phrases[p.length()][poly_hash(p)].push_back(p);
    }
    vector<ull> powers = powers_f(max_len);
    vector<pair<int, int>> intervals;

    for (const auto& pair : grouped_phrases) {
        int len = pair.first;
        const map<ull, vector<string>>& hashes_map = pair.second;

        if (text.size() < len) continue;

        ull h = poly_hash(text.substr(0, len));

        for (int i = 0; i <= (int)text.size() - len; ++i) {
            auto it = hashes_map.find(h);
            if (it != hashes_map.end()) {
                const vector<string>& candidates = it->second;
                string substring = text.substr(i, len);
                for (const string& candidate : candidates) {
                    if (substring == candidate) {
                        intervals.push_back({ i, i + len - 1 });
                        break;
                    }
                }
            }
            if (i < (int)text.size() - len) {
                // Убираем старый символ, добавляем новый
                h = (MOD + h - ((ull)(unsigned char)text[i] * powers[len - 1]) % MOD) % MOD;
                h = (h * P + (ull)(unsigned char)text[i + len]) % MOD;
            }
        }
    }
    int count = count_symbols(intervals);
    int total = text.size();
    double percent = (100.0*count / total);
    cout << "Покрыто символов: " << count << " из " << total << endl;
    cout << "Процент заимствования: " << percent << "%" << endl;
}


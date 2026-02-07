const fs = require('fs');
const path = require('path');

const scoringPath = path.join(__dirname, '../src/utils/scoring_dump.txt');
const resultPath = path.join(__dirname, '../src/utils/result_dump.txt');
const outputPath = path.join(__dirname, '../src/utils/discData.json');

function parseScoring() {
    const content = fs.readFileSync(scoringPath, 'utf8');
    const lines = content.split('\n').filter(l => l.trim());
    const keys = [];
    
    // Line format: INSERT INTO `cmf_shc_disk` VALUES (1, '4', '2', '5', '3', '4', '2', '5', '3');
    // Regex to extract values
    const regex = /VALUES\s*\(\d+,\s*'(\d+)',\s*'(\d+)',\s*'(\d+)',\s*'(\d+)',\s*'(\d+)',\s*'(\d+)',\s*'(\d+)',\s*'(\d+)'\)/;
    
    lines.forEach(line => {
        const match = line.match(regex);
        if (match) {
            // m1, m2, m3, m4, l1, l2, l3, l4
            keys.push({
                m: [parseInt(match[1]), parseInt(match[2]), parseInt(match[3]), parseInt(match[4])],
                l: [parseInt(match[5]), parseInt(match[6]), parseInt(match[7]), parseInt(match[8])]
            });
        }
    });
    return keys;
}

function parseResult() {
    const content = fs.readFileSync(resultPath, 'utf8');
    const lines = content.split('\n').filter(l => l.trim());
    const results = {};
    
    // Line format: INSERT INTO `cmf_shc_disc_result` VALUES (7776, '过度移动');
    const regex = /VALUES\s*\((\d+),\s*'([^']+)'\)/;
    
    lines.forEach(line => {
        const match = line.match(regex);
        if (match) {
            results[match[1]] = match[2];
        }
    });
    return results;
}

const data = {
    scoringKeys: parseScoring(),
    results: parseResult()
};

fs.writeFileSync(outputPath, JSON.stringify(data, null, 2), 'utf8');
console.log(`Generated discData.json with ${data.scoringKeys.length} keys and ${Object.keys(data.results).length} results.`);

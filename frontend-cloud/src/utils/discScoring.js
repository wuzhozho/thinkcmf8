import discData from './discData.json'

// Mapping from numerical type code to Trait name
// Based on Controller: 2=D, 3=S, 4=I, 5=C
// Wait, Controller: case 3: s++, case 4: i++. 
// Standard DISC: D, I, S, C.
// Let's use internal keys 'd', 'i', 's', 'c'.
const TYPE_MAP = {
    2: 'd',
    3: 's',
    4: 'i',
    5: 'c',
    0: null // Mask/Invalid
}

// 类型名称 -> typeCode 的映射（完全按照原 PHP DiscController.php 313-342 行的逻辑）
export const TYPE_CODE_MAP = {
    "成就者": "01",
    "经纪人": "02",
    "评估者": "03",
    "协谈者": "04",
    "创意者": "05",
    "开创者": "06",
    "激发者": "07",
    "调查者": "08",
    "客观思考者": "09",
    "完美主义者": "10",
    "说服者": "11",
    "务实者": "12",
    "推广者": "13",
    "成果导向者": "14",
    "专业者": "15",
    // 特殊类型
    "规则型": "00",
    "过度移动": "00"
}

// Graph Scaling Table ($pos array from PHP)
// Format: [h, d1, i1, s1, c1, d2, i2, s2, c2, d3, i3, s3, c3]
// Keys are strings "-28" to "28".
// d1..c1: Most Scaled
// d2..c2: Least Scaled
// d3..c3: Diff Scaled
const POS_TABLE = {
    "-28": [0,0,0,0,0,0,0,0,0,0,0,0,0],
    "-27": [0,0,0,0,0,0,0,0,0,1,0,1,0],
    "-26": [0,0,0,0,0,0,0,0,0,1+1/5.5,1,1+1/10,1],
    "-25": [0,0,0,0,0,0,0,0,0,1+2/5.5,1+1/8.5,1+2/10,1+1/10],
    "-24": [0,0,0,0,0,0,0,0,0,1+3/5.5,1+2/8.5,1+3/10,1+2/10],
    "-23": [0,0,0,0,0,0,0,0,0,1+4/5.5,1+3/8.5,1+4/10,1+3/10],
    "-22": [0,0,0,0,0,0,0,0,0,1+5/5.5,1+4/8.5,1+5/10,1+4/10],
    "-21": [0,0,0,0,0,0,0,0,0,1+6/5.5,1+5/8.5,1+6/10,1+5/10],
    "-20": [0,0,0,0,0,0,0,0,0,1+7/5.5,1+6/8.5,1+7/10,1+6/10],
    "-19": [0,0,0,0,0,0,0,0,0,1+8/5.5,1+7/8.5,1+8/10,1+7/10],
    "-18": [0,0,0,0,0,0,0,0,0,1+9/5.5,1+8/8.5,1+9/10,1+8/10],
    "-17": [0,0,0,0,0,0,0,0,0,1+10/5.5,1+9/8.5,1+10/10,1+9/10],
    "-16": [0,0,0,0,0,0,0,0,0,3,1+10/8.5,1+11/10,1+10/10],
    "-15": [0,0,0,0,0,0,0,0,0,4,1+11/8.5,1+12/10,1+11/10],
    "-14": [0,0,0,0,0,0,0,0,0,5.5,1+12/8.5,1+13/10,1+12/10],
    "-13": [0,0,0,0,0,0,0,0,0,7,1+13/8.5,1+14/10,1+13/10],
    "-12": [0,0,0,0,0,0,0,0,0,8,1+14/8.5,1+15/10,1+14/10],
    "-11": [0,0,0,0,0,0,0,0,0,9,1+15/8.5,1+16/10,2.5],
    "-10": [0,0,0,0,0,0,0,0,0,10,1+16/8.5,1+17/10,3.25],
    "-9": [0,0,0,0,0,0,0,0,0,11,3,1+18/10,4],
    "-8": [0,0,0,0,0,0,0,0,0,12,3+1/3,1+19/10,5],
    "-7": [0,0,0,0,0,0,0,0,0,14,3+2/3,3,6.5],
    "-6": [0,0,0,0,0,0,0,0,0,15,4,3+1/1.5,8],
    "-5": [0,0,0,0,0,0,0,0,0,16,5.5,3+2/1.5,9.5],
    "-4": [0,0,0,0,0,0,0,0,0,17.5,7,5,11],
    "-3": [0,0,0,0,0,0,0,0,0,18.25,8,6,12],
    "-2": [0,0,0,0,0,0,0,0,0,19,9.5,7,14.5],
    "-1": [0,0,0,0,0,0,0,0,0,20,11,8,16],
    "0": [0,3,1,1,1,28,28,28,28,21,12,10,18],
    "1": [0,6,2,2,2,27.5,26.5,26.5,27,22,14,11.5,18.75],
    "2": [0,9.5,4,3,4,26.5,25,22,26,22.5,15.5,12,19.5],
    "3": [0,12,6.5,4,7,26,23,18,25,23.5,17.5,13,21],
    "4": [0,14,9.5,7,10,25,20,15,23.5,24,19,13.75,22],
    "5": [0,16,12,9.5,13,24,16,12,21.5,24.5,20,14.5,23.5],
    "6": [0,19,15,11,16,22,12,9.5,19.5,25,22,17,25],
    "7": [0,20,16,13,19.5,21,10,7.5,16,25+1/3,23.5,18.5,25+1/6],
    "8": [0,21.5,20,15,21,19.5,7.25,6,13,25+2/3,25,20,25+2/6],
    "9": [0,23,21.5,17,23,18,4,4,12,26,26,21,25+3/6],
    "10": [0,24,23.5,19,24,14,3,2,8,26+1/9,26+1/9.5,22,25+4/6],
    "11": [0,25,25,21,25.5,12,3-1/8,2-1/17,5.5,26+2/9,26+2/9.5,23.5,25+5/6],
    "12": [0,26,26,23.5,27,11,3-2/8,2-2/17,4,26+3/9,26+3/9.5,25,25+6/6],
    "13": [0,26+1/7.5,26+1/8,25,27+1/12,9.5,3-3/8,2-3/17,3,26+4/9,26+4/9.5,26,25+7/6],
    "14": [0,26+2/7.5,26+2/8,26.5,27+2/12,7,3-4/8,2-4/17,3-1/6.5,26+5/9,26+5/9.5,27,25+8/6],
    "15": [0,26+3/7.5,26+3/8,26.5+1/8,27+3/12,5.5,3-5/8,2-5/17,3-2/6.5,26+6/9,26+6/9.5,27+1/12,25+9/6],
    "16": [0,26+4/7.5,26+4/8,26.5+2/8,27+4/12,4,3-6/8,2-6/17,3-3/6.5,26+7/9,26+7/9.5,27+2/12,25+10/6],
    "17": [0,26+5/7.5,26+5/8,26.5+3/8,27+5/12,3,3-7/8,2-7/17,3-4/6.5,26+8/9,26+8/9.5,27+3/12,25+11/6],
    "18": [0,26+6/7.5,26+6/8,26.5+4/8,27+6/12,3-1/5,3-8/8,2-8/17,3-5/6.5,26+9/9,26+9/9.5,27+4/12,27],
    "19": [0,26+7/7.5,26+7/8,26.5+5/8,27+7/12,3-2/5,3-9/8,2-9/17,3-6/6.5,26+10/9,26+10/9.5,27+5/12,27+1/6],
    "20": [0,26+8/7.5,26+8/8,26.5+6/8,27+8/12,3-3/5,3-10/8,2-10/17,3-7/6.5,26+11/9,26+11/9.5,27+6/12,27+2/6],
    "21": [0,26+9/7.5,26+9/8,26.5+7/8,27+9/12,3-4/5,3-11/8,2-11/17,3-8/6.5,26+12/9,26+12/9.5,27+7/12,27+3/6],
    "22": [0,26+10/7.5,26+10/8,26.5+8/8,27+10/12,3-5/5,3-12/8,2-12/17,3-9/6.5,26+13/9,26+13/9.5,27+8/12,27+4/6],
    "23": [0,26+11/7.5,26+11/8,26.5+9/8,27+11/12,3-6/5,3-13/8,2-13/17,3-10/6.5,26+14/9,26+14/9.5,27+9/12,27+5/6],
    "24": [0,26+12/7.5,26+12/8,26.5+10/8,28,3-7/5,3-14/8,2-14/17,3-11/6.5,26+15/9,26+15/9.5,27+10/12,28],
    "25": [0,26+13/7.5,26+13/8,26.5+11/8,28,3-8/5,3-15/8,2-15/17,3-12/6.5,26+16/9,26+16/9.5,27+11/12,28],
    "26": [0,26+14/7.5,26+14/8,28,28,3-9/5,1,2-16/17,1,26+17/9,26+17/9.5,28,28],
    "27": [0,28,26+15/8,28,28,1,1,1,1,28,26+18/9.5,28,28],
    "28": [0,28,28,28,28,1,1,1,1,28,28,28,28]
}

export function calculateDISC(answers) {
    // 1. Calculate Raw Scores
    const raw = {
        m: { d: 0, i: 0, s: 0, c: 0 },
        l: { d: 0, i: 0, s: 0, c: 0 },
        diff: { d: 0, i: 0, s: 0, c: 0 }
    }

    // Iterate over 28 questions
    for (let qId = 0; qId < 28; qId++) {
        // qId is 0-indexed in array, answers are keyed by Index (or ID-1)
        // Store answers uses 0-index.
        const ans = answers[qId] // { m: 1..4, l: 1..4 }
        if (!ans) continue;

        // Validation: Must have m and l
        const mIdx = ans.m // 1-based index (input value from radio)
        const lIdx = ans.l // 1-based index

        // Get key for this question. Keys[qId]
        const key = discData.scoringKeys[qId] // { m: [v1,v2,v3,v4], l: [...] }
        
        // Value for Most choice (mIdx is 1-4, array 0-3)
        // Adjust for index: user selects 1..4, array uses 0..3
        // Wait, input radio values are 1,2,3,4.
        // Array index is mIdx - 1.
        if (mIdx) {
            const typeVal = key.m[mIdx-1]
            const type = TYPE_MAP[typeVal]
            if (type) raw.m[type]++
        }

        if (lIdx) {
            const typeVal = key.l[lIdx-1]
            const type = TYPE_MAP[typeVal]
            if (type) raw.l[type]++
        }
    }

    // Calculate Diff
    raw.diff.d = raw.m.d - raw.l.d
    raw.diff.i = raw.m.i - raw.l.i
    raw.diff.s = raw.m.s - raw.l.s
    raw.diff.c = raw.m.c - raw.l.c

    // 2. Calculate Scaled Positions and Segments
    // Helper to get pos params
    const getPos = (val) => POS_TABLE[String(val)] || POS_TABLE["0"] // Fallback

    const pos = {
        m: {},
        l: {},
        diff: {}
    }

    // Index mapping in POS_TABLE: [h, d1, i1, s1, c1, d2, i2, s2, c2, d3, i3, s3, c3]
    // 1-based index:
    // d1: 1, i1: 2, s1: 3, c1: 4
    // d2: 5, i2: 6, s2: 7, c2: 8
    // d3: 9, i3: 10, s3: 11, c3: 12

    // Most
    pos.m.d = getPos(raw.m.d)[1]
    pos.m.i = getPos(raw.m.i)[2]
    pos.m.s = getPos(raw.m.s)[3]
    pos.m.c = getPos(raw.m.c)[4]

    // Least
    pos.l.d = getPos(raw.l.d)[5]
    pos.l.i = getPos(raw.l.i)[6]
    pos.l.s = getPos(raw.l.s)[7]
    pos.l.c = getPos(raw.l.c)[8]

    // Diff
    pos.diff.d = getPos(raw.diff.d)[9]
    pos.diff.i = getPos(raw.diff.i)[10]
    pos.diff.s = getPos(raw.diff.s)[11]
    pos.diff.c = getPos(raw.diff.c)[12]

    // 3. Calculate Segments (1-7)
    // Formula: ceil(pos / 4). Wait, max pos is ~28. 28/4 = 7.
    const segments = {
        m: {
            d: Math.ceil(pos.m.d / 4),
            i: Math.ceil(pos.m.i / 4),
            s: Math.ceil(pos.m.s / 4),
            c: Math.ceil(pos.m.c / 4),
        },
        l: {
            d: Math.ceil(pos.l.d / 4),
            i: Math.ceil(pos.l.i / 4),
            s: Math.ceil(pos.l.s / 4),
            c: Math.ceil(pos.l.c / 4),
        },
        diff: {
            d: Math.ceil(pos.diff.d / 4),
            i: Math.ceil(pos.diff.i / 4),
            s: Math.ceil(pos.diff.s / 4),
            c: Math.ceil(pos.diff.c / 4),
        }
    }

    // 4. Get Result Type from Diff Segments
    // Key: d i s c (e.g. 7211)
    const typeKey = `${segments.diff.d}${segments.diff.i}${segments.diff.s}${segments.diff.c}`
    // Correction: In SQL dump, ID is Integer.
    // e.g. 7211.
    // Keys in discData.json are Likely strings if I used regex capture.
    const resultName = discData.results[typeKey] || "Unknown"

    // 5. Calculate Plot Coordinates (PX) for SVG
    // Formula from PHP: 415 - 10.5 * p + 10.5
    const getPx = (p) => 415 - 10.5 * p + 10.5

    const coords = {
        m: { d: getPx(pos.m.d), i: getPx(pos.m.i), s: getPx(pos.m.s), c: getPx(pos.m.c) },
        l: { d: getPx(pos.l.d), i: getPx(pos.l.i), s: getPx(pos.l.s), c: getPx(pos.l.c) },
        diff: { d: getPx(pos.diff.d), i: getPx(pos.diff.i), s: getPx(pos.diff.s), c: getPx(pos.diff.c) },
    }

    // 获取 typeCode（用于匹配 resultDescriptions.json）
    const typeCode = TYPE_CODE_MAP[resultName] || "00"

    return {
        raw,
        pos,
        segments,
        resultName,
        typeCode,
        coords
    }
}

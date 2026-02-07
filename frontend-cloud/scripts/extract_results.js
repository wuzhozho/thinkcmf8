import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const SOURCE_DIR = 'e:/xm/thinkcmf-v8.0.1/public/themes/default/shc/disc/r';
const OUTPUT_FILE = path.join(__dirname, '../src/utils/resultDescriptions.json');

function extractContent(html) {
    const result = {
        title: '',
        characteristics: [],
        description: []
    };

    // Extract Title
    const titleMatch = html.match(/<div id="typetitle">(.*?)<\/div>/);
    if (titleMatch) {
        result.title = titleMatch[1].trim();
    }

    // Extract Characteristics Table
    const tableRegion = html.match(/<table class="table mytable1">([\s\S]*?)<\/table>/);
    if (tableRegion) {
        const rows = tableRegion[1].match(/<tr>([\s\S]*?)<\/tr>/g);
        if (rows) {
            rows.forEach(row => {
                const cols = row.match(/<td>([\s\S]*?)<\/td>/g);
                if (cols && cols.length >= 2) {
                    const label = cols[0].replace(/<\/?td>/g, '').trim();
                    const value = cols[1].replace(/<\/?td>/g, '').trim();
                    result.characteristics.push({ label, value });
                }
            });
        }
    }

    // Extract Description Table
    const tables = html.match(/<table[\s\S]*?>([\s\S]*?)<\/table>/g);
    if (tables && tables.length >= 2) {
        // Typically the description table is the second one
        const descTable = tables[1];
        const rows = descTable.match(/<tr>([\s\S]*?)<\/tr>/g);
        if (rows) {
            rows.forEach(row => {
                let text = row.replace(/<[^>]+>/g, '').trim();
                text = text.replace(/[\r\n]+/g, ' ').replace(/\s+/g, ' ');
                if (text) {
                    result.description.push(text);
                }
            });
        }
    }

    return result;
}

try {
    if (!fs.existsSync(SOURCE_DIR)) {
        console.error(`Source directory not found: ${SOURCE_DIR}`);
        process.exit(1);
    }

    const files = fs.readdirSync(SOURCE_DIR);
    const database = {};

    files.forEach(file => {
        if (path.extname(file) === '.html') {
            const filePath = path.join(SOURCE_DIR, file);
            const content = fs.readFileSync(filePath, 'utf8');
            const id = path.basename(file, '.html');
            
            console.log(`Processing ${id}...`);
            database[id] = extractContent(content);
        }
    });

    fs.writeFileSync(OUTPUT_FILE, JSON.stringify(database, null, 2), 'utf8');
    console.log(`Successfully extracted ${Object.keys(database).length} result types to ${OUTPUT_FILE}`);

} catch (error) {
    console.error('Error:', error);
    process.exit(1);
}

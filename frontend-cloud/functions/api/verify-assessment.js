/**
 * GET/POST /api/verify-assessment
 * GET: Check if locked
 * POST: Verify password
 */
export async function onRequest({ request, env }) {
    try {
        const configPassRow = await env.DB.prepare('SELECT value FROM config WHERE key = "assessment_password"').first();
        const configExpiryRow = await env.DB.prepare('SELECT value FROM config WHERE key = "assessment_expiry"').first();
        const expiry = configExpiryRow ? configExpiryRow.value : null;

        // Common expiry check
        if (expiry) {
            const now = new Date();
            const expiryDate = new Date(expiry);
            if (now > expiryDate) {
                 return new Response(JSON.stringify({ locked: true, reason: "expired", message: "测评已停止开放" }), { headers: { "Content-Type": "application/json" } });
            }
        }
        
        // GET Check
        if (request.method === 'GET') {
            const hasPassword = !!(configPassRow && configPassRow.value);
            
            if (!hasPassword) {
                 return new Response(JSON.stringify({ 
                     locked: true, 
                     reason: 'not_started',
                     message: "活动未开始" 
                 }), { headers: { "Content-Type": "application/json" } });
            }

            // Has password -> Locked until verified (client side handles verification)
            // Wait, if has password, checking 'locked' status.
            // Client asks "is it locked?". Yes, it uses password protection.
            return new Response(JSON.stringify({ 
                locked: true, 
                reason: 'password_required',
                message: "请输入活动密码"
            }), { headers: { "Content-Type": "application/json" } });
        }

        // POST Verify
        if (request.method === 'POST') {
            const { password } = await request.json();
            const correctPassword = configPassRow ? configPassRow.value : null;

            if (!correctPassword) {
                 // No config password -> Cannot unlock
                 return new Response(JSON.stringify({ success: false, message: "活动未开始" }), { headers: { "Content-Type": "application/json" } });
            }

            if (password !== correctPassword) {
                return new Response(JSON.stringify({ success: false, message: "密码错误" }), { headers: { "Content-Type": "application/json" } });
            }
            
            // Success
            return new Response(JSON.stringify({ success: true }), { headers: { "Content-Type": "application/json" } });
        }

    } catch (e) {
        return new Response(JSON.stringify({ error: e.message }), { status: 500 });
    }
}

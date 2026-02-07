/**
 * GET/POST /api/verify-brain
 * GET: Check if locked
 * POST: Verify password
 */
export async function onRequest({ request, env }) {
    try {
        const configPassRow = await env.DB.prepare('SELECT value FROM config WHERE key = "brain_test_password"').first();
        const configExpiryRow = await env.DB.prepare('SELECT value FROM config WHERE key = "brain_test_expiry"').first();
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
            const isLocked = !!(configPassRow && configPassRow.value);
            return new Response(JSON.stringify({ locked: isLocked }), { headers: { "Content-Type": "application/json" } });
        }

        // POST Verify
        if (request.method === 'POST') {
            const { password } = await request.json();
            const correctPassword = configPassRow ? configPassRow.value : null;

            if (correctPassword) {
                if (password !== correctPassword) {
                    return new Response(JSON.stringify({ success: false, message: "密码错误" }), { headers: { "Content-Type": "application/json" } });
                }
            }
            // Success
            return new Response(JSON.stringify({ success: true }), { headers: { "Content-Type": "application/json" } });
        }

    } catch (e) {
        return new Response(JSON.stringify({ error: e.message }), { status: 500 });
    }
}

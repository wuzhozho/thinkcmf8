/**
 * DELETE /api/admin/data/:id
 */
export async function onRequestDelete({ request, env, params }) {
    const id = params.id;
    
    // Auth Check
    const authHeader = request.headers.get('Authorization');
    const token = authHeader && authHeader.split(' ')[1];
    if (!token) return new Response("Unauthorized", { status: 401 });
    
    let user = await env.DB.prepare('SELECT * FROM admin_users WHERE password_hash = ?').bind(token).first();
    // Master Token Bypass
    if (token === 'master_token_session') {
        user = { id: 0, username: 'master' };
    }

    if (!user) return new Response("Unauthorized", { status: 401 });

    try {
        await env.DB.prepare('DELETE FROM results WHERE id = ?').bind(id).run();
        return new Response(JSON.stringify({ success: true }), { headers: { "Content-Type": "application/json" } });
    } catch (e) {
        return new Response(JSON.stringify({ error: e.message }), { status: 500 });
    }
}

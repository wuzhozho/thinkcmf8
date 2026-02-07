/**
 * POST /api/admin/clean
 * Clear result data
 */
export async function onRequestPost({ request, env }) {
  // Auth Check
  const authHeader = request.headers.get('Authorization');
  const token = authHeader && authHeader.split(' ')[1];
  
  if (!token) return new Response("Unauthorized", { status: 401 });
  const valid = await env.DB.prepare('SELECT 1 FROM admin_users WHERE password_hash = ?').bind(token).first();
  if (!valid) return new Response("Unauthorized", { status: 401 });

  try {
      // Clear ONLY results (not admin_users or config)
      await env.DB.prepare('DELETE FROM results').run();
      return new Response(JSON.stringify({ success: true }), { headers: { "Content-Type": "application/json" } });
  } catch (e) {
      return new Response(JSON.stringify({ error: e.message }), { status: 500 });
  }
}

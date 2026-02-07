/**
 * GET /api/admin/data
 * Headers: Authorization: Bearer <token>
 */
export async function onRequestGet({ request, env }) {
  // Auth Check
  const authHeader = request.headers.get('Authorization');
  const token = authHeader && authHeader.split(' ')[1];
  
  if (!token) return new Response("Unauthorized", { status: 401 });
  
  // Verify token (which is password_hash)
  const valid = await env.DB.prepare('SELECT 1 FROM admin_users WHERE password_hash = ?').bind(token).first();
  if (!valid) return new Response("Unauthorized", { status: 401 });

  // Fetch Data (DISC only)
  const results = await env.DB.prepare('SELECT * FROM results WHERE result_type != "brain" ORDER BY created_at DESC').all();

  return new Response(JSON.stringify(results.results), {
    headers: { "Content-Type": "application/json" }
  });
}

/**
 * POST /api/admin/login
 * Body: { username, password }
 */
export async function onRequestPost({ request, env }) {
  try {
    const { username, password } = await request.json();

    if (!username || !password) {
      return new Response(JSON.stringify({ error: "Missing required fields" }), { status: 400 });
    }

    // Hash the password (SHA-256)
    const msgBuffer = new TextEncoder().encode(password);
    const hashBuffer = await crypto.subtle.digest('SHA-256', msgBuffer);
    const hashArray = Array.from(new Uint8Array(hashBuffer));
    const passwordHash = hashArray.map(b => b.toString(16).padStart(2, '0')).join('');

    // Check DB
    const user = await env.DB.prepare('SELECT * FROM admin_users WHERE username = ? AND password_hash = ?')
      .bind(username, passwordHash)
      .first();

    if (user) {
      // Success. Return the hash as the "token" for simplicity in this scope.
      return new Response(JSON.stringify({ success: true, token: passwordHash }), {
        headers: { "Content-Type": "application/json" }
      });
    } else {
      return new Response(JSON.stringify({ error: "Invalid credentials" }), { status: 401 });
    }
  } catch (e) {
    return new Response(JSON.stringify({ error: e.message }), { status: 500 });
  }
}

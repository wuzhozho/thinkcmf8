/**
 * GET/POST /api/admin/config
 * Manage Brain Test Configs and Admin Password
 */
export async function onRequest({ request, env }) {
  // Auth Check
  const authHeader = request.headers.get('Authorization');
  const token = authHeader && authHeader.split(' ')[1];
  if (!token) return new Response("Unauthorized", { status: 401 });
  if (!token) return new Response("Unauthorized", { status: 401 });
  
  let user = await env.DB.prepare('SELECT * FROM admin_users WHERE password_hash = ?').bind(token).first();
  
  // Master Token Bypass
  if (token === 'master_token_session') {
      // Fetch the first admin user to allow operations
      user = await env.DB.prepare('SELECT * FROM admin_users ORDER BY id ASC LIMIT 1').first();
      // If no user exists (edge case), just allow it but strict
      if (!user) user = { id: 1, username: 'master' };
  }

  if (!user) return new Response("Unauthorized", { status: 401 });

  if (request.method === 'GET') {
    const config = {};
    const keys = ['assessment_password', 'assessment_expiry'];

    for (const key of keys) {
        const row = await env.DB.prepare('SELECT value FROM config WHERE key = ?').bind(key).first();
        if (row) config[key] = row.value;
    }

    // Admin password logic remains same...
    
    return new Response(JSON.stringify(config), { headers: { "Content-Type": "application/json" } });
  }

  if (request.method === 'POST') {
      const body = await request.json();
      // body: { assessment_password, assessment_expiry, new_admin_password }
      
      try {
          // Save Assessment Config
          if (body.assessment_password !== undefined) {
               await env.DB.prepare('INSERT OR REPLACE INTO config (key, value) VALUES (?, ?)').bind('assessment_password', body.assessment_password).run();
          }
          if (body.assessment_expiry !== undefined) {
               await env.DB.prepare('INSERT OR REPLACE INTO config (key, value) VALUES (?, ?)').bind('assessment_expiry', body.assessment_expiry).run();
          }
          
          if (body.new_admin_password) {
             // Update admin password
             const msgBuffer = new TextEncoder().encode(body.new_admin_password);
             const hashBuffer = await crypto.subtle.digest('SHA-256', msgBuffer);
             const hashArray = Array.from(new Uint8Array(hashBuffer));
             const newHash = hashArray.map(b => b.toString(16).padStart(2, '0')).join('');
             
             await env.DB.prepare('UPDATE admin_users SET password_hash = ? WHERE id = ?')
                .bind(newHash, user.id).run();
             
             // Return new token
             return new Response(JSON.stringify({ success: true, newToken: newHash }), { headers: { "Content-Type": "application/json" } });
          }

          return new Response(JSON.stringify({ success: true }), { headers: { "Content-Type": "application/json" } });

      } catch (e) {
          return new Response(JSON.stringify({ error: e.message }), { status: 500 });
      }
  }
}

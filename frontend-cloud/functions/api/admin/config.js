/**
 * GET/POST /api/admin/config
 * Manage Brain Test Configs and Admin Password
 */
export async function onRequest({ request, env }) {
  // Auth Check
  const authHeader = request.headers.get('Authorization');
  const token = authHeader && authHeader.split(' ')[1];
  if (!token) return new Response("Unauthorized", { status: 401 });
  const user = await env.DB.prepare('SELECT * FROM admin_users WHERE password_hash = ?').bind(token).first();
  if (!user) return new Response("Unauthorized", { status: 401 });

  if (request.method === 'GET') {
      const configs = await env.DB.prepare('SELECT * FROM config').all();
      // Transform to object
      const configObj = {};
      if (configs.results) {
          configs.results.forEach(c => configObj[c.key] = c.value);
      }
      return new Response(JSON.stringify(configObj), { headers: { "Content-Type": "application/json" } });
  }

  if (request.method === 'POST') {
      const body = await request.json();
      // body: { brain_test_password, brain_test_expiry, new_admin_password }
      
      try {
          if (body.brain_test_password !== undefined) {
              await env.DB.prepare('INSERT INTO config (key, value) VALUES (?, ?) ON CONFLICT(key) DO UPDATE SET value = ?')
                .bind('brain_test_password', body.brain_test_password, body.brain_test_password).run();
          }
          if (body.brain_test_expiry !== undefined) {
              await env.DB.prepare('INSERT INTO config (key, value) VALUES (?, ?) ON CONFLICT(key) DO UPDATE SET value = ?')
                .bind('brain_test_expiry', body.brain_test_expiry, body.brain_test_expiry).run();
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

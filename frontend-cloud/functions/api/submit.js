/**
 * POST /api/submit
 * Handles DISC assessment submission
 */
export async function onRequestPost({ request, env }) {
  try {
    const { userName, scores, resultType } = await request.json();

    // Basic Validation
    if (!userName || !scores || !resultType) {
      return new Response(JSON.stringify({ error: "Missing required fields" }), {
        status: 400,
        headers: { "Content-Type": "application/json" }
      });
    }

    // Insert into D1
    // The binding name "DB" must match wrangler.toml [[d1_databases]] binding
    
    // User Request: Do not record Brain Test data
    if (resultType === 'brain') {
        return new Response(JSON.stringify({ 
            success: true, 
            message: "Brain Test results are not stored per configuration." 
        }), {
            headers: { "Content-Type": "application/json" }
        });
    }

    const result = await env.DB.prepare(
      `INSERT INTO results (user_name, scores_json, result_type) VALUES (?, ?, ?)`
    )
      .bind(userName, JSON.stringify(scores), resultType)
      .run();

    if (result.success) {
        return new Response(JSON.stringify({ 
            success: true, 
            id: result.meta.last_row_id 
        }), {
            headers: { "Content-Type": "application/json" }
        });
    } else {
        throw new Error("D1 Insert failed");
    }

  } catch (e) {
    return new Response(JSON.stringify({ error: e.message }), {
      status: 500,
      headers: { "Content-Type": "application/json" }
    });
  }
}

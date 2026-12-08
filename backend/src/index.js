export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    const headers = {
      "content-type": "application/json; charset=utf-8",
      "access-control-allow-origin": "*",
      "access-control-allow-methods": "GET, POST, OPTIONS",
      "access-control-allow-headers": "content-type, authorization"
    };

    if (request.method === "OPTIONS") {
      return new Response(null, { status: 204, headers });
    }

    if (url.pathname === "/health" && request.method === "GET") {
      return Response.json(
        { ok: true, service: "shopping-customer-api", stage: "catalog-cache-enabled" },
        { headers: { ...headers, "cache-control": "no-store" } }
      );
    }

    if (
      (url.pathname === "/api/products" || url.pathname === "/api/catalogs") &&
      request.method === "GET"
    ) {
      const shopId = url.searchParams.get("shop_id");
      if (!shopId || shopId.length > 128) {
        return Response.json(
          { error: "valid shop_id is required" },
          { status: 400, headers: { ...headers, "cache-control": "no-store" } }
        );
      }

      if (url.pathname === "/api/products") {
        const { results } = await env.DB.prepare(
          "SELECT id, catalog_id, name, description, price_paise, image_key, stock FROM products WHERE shop_id = ? AND active = 1 AND stock > 0 ORDER BY created_at DESC"
        ).bind(shopId).all();

        return Response.json(
          { products: results },
          { headers: { ...headers, "cache-control": "public, max-age=0, s-maxage=60" } }
        );
      }

      const { results } = await env.DB.prepare(
        "SELECT id, title, description FROM catalogs WHERE shop_id = ? AND active = 1 ORDER BY created_at DESC"
      ).bind(shopId).all();

      return Response.json(
        { catalogs: results },
        { headers: { ...headers, "cache-control": "public, max-age=0, s-maxage=60" } }
      );
    }

    return Response.json(
      { error: "not_found" },
      { status: 404, headers: { ...headers, "cache-control": "no-store" } }
    );
  }
};

import { onRequestPost as __api_submit_js_onRequestPost } from "E:\\xm\\thinkcmf-v8.0.1\\frontend-cloud\\functions\\api\\submit.js"

export const routes = [
    {
      routePath: "/api/submit",
      mountPath: "/api",
      method: "POST",
      middlewares: [],
      modules: [__api_submit_js_onRequestPost],
    },
  ]
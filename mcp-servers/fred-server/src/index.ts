import { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { StdioServerTransport } from "@modelcontextprotocol/sdk/server/stdio.js";
import { z } from "zod";

const FRED_BASE = "https://api.stlouisfed.org/fred";
const API_KEY = process.env.FRED_API_KEY;

if (!API_KEY) {
  console.error("FRED_API_KEY environment variable is required");
  process.exit(1);
}

async function fredFetch(path: string, params: Record<string, string>) {
  const url = new URL(`${FRED_BASE}/${path}`);
  url.searchParams.set("api_key", API_KEY!);
  url.searchParams.set("file_type", "json");
  for (const [k, v] of Object.entries(params)) url.searchParams.set(k, v);
  const res = await fetch(url);
  if (!res.ok) throw new Error(`FRED API error: ${res.status} ${res.statusText}`);
  return res.json();
}

const server = new McpServer({
  name: "fred-economic-data",
  version: "1.0.0",
});

server.tool(
  "get_rate_data",
  "Fetch FRED time series observations (dates + values)",
  {
    series_id: z.string().describe("FRED series ID, e.g. FEDFUNDS, DGS10"),
    observation_start: z.string().optional().describe("Start date YYYY-MM-DD"),
    observation_end: z.string().optional().describe("End date YYYY-MM-DD"),
    limit: z.number().optional().default(30).describe("Max observations to return"),
  },
  async ({ series_id, observation_start, observation_end, limit }) => {
    const params: Record<string, string> = {
      series_id,
      sort_order: "desc",
      limit: String(limit ?? 30),
    };
    if (observation_start) params.observation_start = observation_start;
    if (observation_end) params.observation_end = observation_end;
    const data = await fredFetch("series/observations", params);
    return { content: [{ type: "text" as const, text: JSON.stringify(data.observations, null, 2) }] };
  }
);

server.tool(
  "get_series_info",
  "Get metadata about a FRED series (title, frequency, units)",
  { series_id: z.string().describe("FRED series ID") },
  async ({ series_id }) => {
    const data = await fredFetch("series", { series_id });
    const s = data.seriess?.[0];
    const info = s
      ? { title: s.title, frequency: s.frequency, units: s.units, last_updated: s.last_updated }
      : data;
    return { content: [{ type: "text" as const, text: JSON.stringify(info, null, 2) }] };
  }
);

const transport = new StdioServerTransport();
await server.connect(transport);

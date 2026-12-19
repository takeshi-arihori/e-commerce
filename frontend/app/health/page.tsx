import { connection } from "next/server";
import { Suspense } from "react";

type BackendHealth = {
  status: string;
  service: string;
  database: string;
};

async function getBackendHealth(): Promise<{
  ok: boolean;
  detail: string;
  payload?: BackendHealth;
}> {
  await connection();

  const backendUrl = process.env.BACKEND_INTERNAL_URL ?? "http://nginx";

  try {
    const response = await fetch(`${backendUrl}/health`, {
      cache: "no-store",
    });
    const payload = (await response.json()) as BackendHealth;

    return {
      ok: response.ok && payload.status === "ok",
      detail: `${response.status} ${response.statusText}`,
      payload,
    };
  } catch (error) {
    return {
      ok: false,
      detail: error instanceof Error ? error.message : "backend unreachable",
    };
  }
}

async function HealthStatus() {
  const backend = await getBackendHealth();

  return (
    <dl className="grid gap-4 text-left">
      <div>
        <dt className="font-semibold">Frontend</dt>
        <dd>ok</dd>
      </div>
      <div>
        <dt className="font-semibold">Backend</dt>
        <dd>{backend.ok ? "ok" : "error"}</dd>
      </div>
      <div>
        <dt className="font-semibold">Backend detail</dt>
        <dd>{backend.detail}</dd>
      </div>
      <div>
        <dt className="font-semibold">Database</dt>
        <dd>{backend.payload?.database ?? "unknown"}</dd>
      </div>
    </dl>
  );
}

export default function HealthPage() {
  return (
    <main className="mx-auto flex min-h-full w-full max-w-xl flex-col justify-center gap-6 px-6 py-16">
      <h1 className="text-3xl font-semibold">Health</h1>
      <Suspense fallback={<p>Checking backend...</p>}>
        <HealthStatus />
      </Suspense>
    </main>
  );
}

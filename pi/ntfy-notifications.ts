import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";

async function notify(message: string): Promise<void> {
  const topic = process.env.NTFY_AGENT_TOPIC;
  if (!topic) {
    // Same behavior as the Vibe hook scripts: no topic, no notification.
    console.error("NTFY_AGENT_TOPIC is not set, skipping notification");
    return;
  }
  try {
    await fetch(`https://ntfy.sh/${topic}`, {
      method: "POST",
      body: message,
    });
  } catch (error) {
    // Never let a failed notification break the agent loop.
    console.error(`[ntfy-notify] failed to notify: ${(error as Error).message}`);
  }
}

export default function (pi: ExtensionAPI) {
  pi.on("agent_settled", async () => {
    await notify("Pi is done.");
  });

  pi.on("ui_prompt_start", async () => {
    await notify("Pi is waiting.");
  });
}

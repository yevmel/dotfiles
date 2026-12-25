import type { ExtensionAPI, ExtensionContext } from "@earendil-works/pi-coding-agent";

   const STATUS_KEY = "elapsed";

   function format(ms: number): string {
     const total = Math.max(0, Math.floor(ms / 1000));
     const m = Math.floor(total / 60);
     const s = total % 60;
     return `${m}:${String(s).padStart(2, "0")}`;
   }

   export default function (pi: ExtensionAPI) {
     let startedAt = 0;
     let timer: ReturnType<typeof setInterval> | undefined;

     const stopTimer = () => {
       if (timer !== undefined) {
         clearInterval(timer);
         timer = undefined;
       }
     };

     const render = (ctx: ExtensionContext) => {
       ctx.ui.setStatus(
         STATUS_KEY,
         ctx.ui.theme.fg("dim", `⏱ ${format(Date.now() - startedAt)}`),
       );
     };

     pi.on("before_agent_start", (_event, ctx) => {
       stopTimer();
       startedAt = Date.now();
       render(ctx);
       timer = setInterval(() => render(ctx), 1000);
     });

     pi.on("agent_settled", (_event, ctx) => {
       stopTimer();
       // Stop updating, but leave the final value visible.
       // render(ctx);


       ctx.ui.setStatus(
         STATUS_KEY,
         ctx.ui.theme.fg("success", `✓ ${format(Date.now() - startedAt)}`),
       );
     });

     pi.on("session_shutdown", (_event, ctx) => {
       stopTimer();
       ctx.ui.setStatus(STATUS_KEY, undefined);
     });
   }

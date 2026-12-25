import { pathToFileURL } from 'node:url'

import { CODEX, handle as handleWith, main } from '../core/hook.ts'
import type { Env, HookInput, HookOutput } from '../core/hook.ts'

export { agentIdFrom, bareInteractiveShell, commandOf, factoryRoot, NOTES, repoTop, responseOk, shellCommand } from '../core/hook.ts'
export type { Env, HookInput, HookOutput } from '../core/hook.ts'

export const handle = (input: HookInput, env: Env = process.env, sessionDir: string = process.cwd()): Promise<HookOutput> => handleWith(input, env, sessionDir, CODEX)

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) void main(CODEX)

import { pathToFileURL } from 'node:url'

import { CLAUDE, handle as handleWith, main } from './core/hook.ts'
import type { Env, HookInput, HookOutput } from './core/hook.ts'

export { carriesCommand, claudeCommandOf, claudePlainReview, CLAUDE_NOTES, factoryRoot, isTaskNotification, subagentPrompt } from './core/hook.ts'
export type { Env, HookInput, HookOutput } from './core/hook.ts'

export const sessionDirOf = (env: Env): string => env.CLAUDE_PROJECT_DIR || process.cwd()

export const handle = (input: HookInput, env: Env = process.env, sessionDir: string = sessionDirOf(env)): Promise<HookOutput> => handleWith(input, env, sessionDir, CLAUDE)

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) void main(CLAUDE, sessionDirOf(process.env))

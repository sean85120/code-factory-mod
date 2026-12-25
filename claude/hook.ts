import { CLAUDE, handle as handleWith, isEntry, main } from './core/hook.ts'
import type { Env, HookInput, HookOutput } from './core/hook.ts'

export { carriesCommand, claudeCommandOf, claudePlainReview, CLAUDE_NOTES, factoryRoot, isTaskNotification, subagentPrompt } from './core/hook.ts'
export type { Env, HookInput, HookOutput } from './core/hook.ts'

export const sessionDirOf = (env: Env): string => env.CLAUDE_PROJECT_DIR || process.cwd()

export const handle = (input: HookInput, env: Env = process.env, sessionDir: string = sessionDirOf(env)): Promise<HookOutput> => handleWith(input, env, sessionDir, CLAUDE)

if (isEntry(import.meta.url, process.argv[1])) void main(CLAUDE, sessionDirOf(process.env))

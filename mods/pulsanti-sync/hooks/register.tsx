import type { Engine, Register } from 'claude-code'

// Mostra due pulsanti sopra il prompt, solo nelle cartelle che hanno
// i comandi /stato e /sync (i repository Claude-GitHub, Vectorworks, Blender...).
export const register: Register = on => {
  let checkedRoot = ''
  let hasCommands = false

  const ready = async ($: Engine): Promise<boolean> => {
    const root = await $.session.root()
    if (root !== checkedRoot) {
      checkedRoot = root
      try {
        await $.fs.stat(`${root}/.claude/commands/stato.md`)
        await $.fs.stat(`${root}/.claude/commands/sync.md`)
        hasCommands = true
      } catch {
        hasCommands = false
      }
    }
    return hasCommands
  }

  on('ui.render', { component: 'AbovePrompt' }, async ($, e, next) => {
    if (e.props.hasSurvey || !(await ready($))) {
      return next(e)
    }

    const { Box, Button, Text } = $.ui.resolve(e)

    return (
      <Box gap="sm">
        <Text dimColor>GitHub</Text>
        <Button key="stato" label="Stato" onPress={() => void $.prompt.submit({ text: '/stato' })} />
        <Button key="sync" label="Sync" onPress={() => void $.prompt.submit({ text: '/sync' })} />
      </Box>
    )
  })
}

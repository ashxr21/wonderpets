export function makeStamp(action, user) {
  const who = typeof user?.firstName === 'string' && user.firstName.trim()
    ? user.firstName.trim().toLowerCase()
    : 'user'

  return `${action} ${who} ${new Date().toISOString().slice(0, 10)}`
}

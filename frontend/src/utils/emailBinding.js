export function isStudent(user) {
  return !!user && Number(user.role) === 0
}

export function hasBoundEmail(user) {
  return !!(user && user.email && String(user.email).trim())
}

export function needBindEmail(user) {
  return isStudent(user) && !hasBoundEmail(user)
}

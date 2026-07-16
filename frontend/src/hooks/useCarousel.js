export function normalizeIndex(index, count) {
  if (!count) return 0
  return ((index % count) + count) % count
}

export function shouldMoveBySwipe(startX, endX, threshold = 40) {
  return Math.abs(endX - startX) >= threshold
}

export function getSwipeDirection(startX, endX) {
  return endX < startX ? 'next' : 'prev'
}

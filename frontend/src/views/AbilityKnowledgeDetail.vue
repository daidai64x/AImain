<template>
  <component :is="activeComponent" />
</template>

<script>
import AbilityKnowledgeDetailUnified from './AbilityKnowledgeDetailUnified.vue'
import AbilityKnowledgeDetailOriginalApp from './AbilityKnowledgeDetailOriginalApp.vue'

export default {
  name: 'AbilityKnowledgeDetail',
  components: {
    AbilityKnowledgeDetailUnified,
    AbilityKnowledgeDetailOriginalApp
  },
  computed: {
    activeComponent() {
      const key = String(this.$route.params.key || '')
      return key.startsWith('app-')
        ? 'AbilityKnowledgeDetailOriginalApp'
        : 'AbilityKnowledgeDetailUnified'
    }
  }
}
</script>

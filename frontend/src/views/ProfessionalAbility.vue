<template>
  <component :is="activeComponent" />
</template>

<script>
import ProfessionalAbilityUnified from './ProfessionalAbilityUnified.vue'
import ProfessionalAbilityOriginalApp from './ProfessionalAbilityOriginalApp.vue'

export default {
  name: 'ProfessionalAbility',
  components: {
    ProfessionalAbilityUnified,
    ProfessionalAbilityOriginalApp
  },
  computed: {
    activeComponent() {
      return String(this.$route.params.id) === '5'
        ? 'ProfessionalAbilityOriginalApp'
        : 'ProfessionalAbilityUnified'
    }
  }
}
</script>

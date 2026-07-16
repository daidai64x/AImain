import Vue from 'vue'
import App from './App.vue'
import router from './router'
import store from './store'
import ElementUI from 'element-ui'
import 'element-ui/lib/theme-chalk/index.css'
import api from './api'

//豆包说加的
import axios from 'axios'
axios.defaults.baseURL = '/api' 

Vue.config.productionTip = false
Vue.use(ElementUI)
Vue.prototype.$http = api

new Vue({
  router,
  store,
  render: h => h(App)
}).$mount('#app')

<template>
    <div>
      <form @submit.prevent="verify2FA">
        <label for="one_time_password">One Time Password</label>
        <input type="text" v-model="oneTimePassword" required>
        <button type="submit">Verify</button>
      </form>
    </div>
  </template>
  
  <script>
  import axios from 'axios';
  
  export default {
    data() {
      return {
        oneTimePassword: ''
      };
    },
    methods: {
      verify2FA() {
        axios.post('/api/2fa/verify', { one_time_password: this.oneTimePassword }, {
          headers: { Authorization: `Bearer ${localStorage.getItem('token')}` }
        }).then(() => {
          this.$router.push({ name: 'home' });
        }).catch(error => {
          console.error(error);
        });
      }
    }
  }
  </script>
  
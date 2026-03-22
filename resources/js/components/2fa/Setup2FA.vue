<template>
    <div>
      <div v-if="qrImage">
        <div v-html="qrImage"></div>
      </div>
      <p v-if="secret">Secret: {{ secret }}</p>
      <button @click="enable2FA">Enable 2FA</button>
    </div>
  </template>
  
  <script>
  import axios from 'axios';
  
  export default {
    data() {
      return {
        qrImage: '',
        secret: ''
      };
    },
    created() {
      axios.get('/api/2fa/setup', {
        headers: { Authorization: `Bearer ${localStorage.getItem('token')}` }
      }).then(response => {
        this.qrImage = response.data.QR_Image;             
        this.secret = response.data.secret;
      }).catch(error => {
        console.error('Error fetching 2FA setup:', error); // Debugging line
      });
    },
    methods: {
      enable2FA() {
        axios.post('/api/2fa/setup', { secret: this.secret }, {
          headers: { Authorization: `Bearer ${localStorage.getItem('token')}` }
        }).then(() => {
          this.$router.push({ name: 'home' });
        }).catch(error => {
          console.error('Error enabling 2FA:', error); // Debugging line
        });
      }
    }
  }
  </script>
  
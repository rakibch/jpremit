<template>
  <footer v-show="isFooterBarVisible" class="footer">
    <div class="container-fluid">
      <div class="level">
        <div class="level-left">
          <div class="level-item">
            <div class="footer-copyright">
              <b>&copy; {{ year }}, JRF</b>
            </div>
          </div>
        </div>
        <div class="level-right">
          <div class="level-item">
            <div class="logo">
              <a href="https://jrfremit.com">
                <img src="/images/jrf_logo.svg" alt="jrfremit.com"/>
              </a>
            </div>
          </div>
        </div>
      </div>
    </div>
  </footer>
</template>

<script>
    import dayjs from 'dayjs'
    import {mapState} from 'vuex'

    export default {
        name: "AdminFooterComponent",
        computed: {
            year() {
                return dayjs().year()
            },
            ...mapState([
                'isFooterBarVisible'
            ])
        }
    }
</script>

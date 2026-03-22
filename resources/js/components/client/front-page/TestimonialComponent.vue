<template>
    <div class="testimonial w-100 d-flex flex-column justify-content-center">
        <div class="title text-center my-4">
            {{ cLang.fivestar_reviews }}
        </div>
        <vueper-slides
            class="no-shadow"
            :visible-slides="visibleSlides"
            :dragging-distance="70"
            :slideMultiple="false"
            :arrowsOutside="true"
            :bullets="false"
            :gap="10">
            <vueper-slide v-for="(slide, key) in slides"
                          :key="key"
                          :content="slide.review"
                          :image="slide.reviewer_image"
                          :title="slide.reviewer_name + ' - ' + slide.reviewer_designation"/>
        </vueper-slides>
    </div>
</template>

<script>
    import {VueperSlide, VueperSlides} from 'vueperslides';

    export default {
        components: {
            VueperSlides,
            VueperSlide,
        },
        data() {
            return {
                slides: [],
                visibleSlides: 3,
            };
        },
        mounted() {
            this.fetchReview();

            if (window.innerWidth <= 600) {
                this.visibleSlides = 1;
            } else if (window.innerWidth <= 992) {
                this.visibleSlides = 2;
            } else {
                this.visibleSlides = 3;
            }
        },
        methods: {
            fetchReview() {
                axios.get(`/api/fetch/reviews`)
                    .then(response => {
                        this.slides = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    });
            }
        },
    };
</script>

<style lang="scss" scoped>
    .body {
        .testimonial {
            background: url("/images/country-background.png") no-repeat;
            background-size: cover;
            padding: 1% 15%;

            .title {
                font-size: 32px;

                @media (max-width: 600px) {
                    font-size: 26px;
                }
            }

            .vueperslide--active {
                transform: scale(1.2);
            }
        }
    }
</style>

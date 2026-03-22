<template>
    <div v-if="this.$route.name === 'top'" class="partners d-flex flex-column align-items-center mt-4">
        <div class="titles mb-3">{{cLang.jrf_associated_partner}}</div>
        <div class="prevnext d-flex">
            <button type="button" @click="$refs.prev.click()" class="prev">
                <img :src="prevIcon" alt="">
            </button>
            <button type="button" @click="$refs.next.click()" class="next">
                <img :src="nextIcon" alt="">
            </button>
        </div>
        <div class="partner-logo d-flex justify-content-between w-80 mb-4">
            <carousel
                v-if="images.length > 0"
                :items="visibleImages"
                :autoplay="true"
                :nav="false"
                :dots="false"
                class="w-100">

                <template slot="prev">
                    <span hidden ref="prev" class="prev">prev</span>
                </template>
                <template slot="next">
                    <span hidden ref="next" class="next">next</span>
                </template>

                <div v-for="(img, index) in images" :key="index">
                    <img :src="img.file_url" :alt="img.category">
                </div>
            </carousel>
        </div>
    </div>
</template>

<script>
    import carousel from 'vue-owl-carousel';

    export default {
        name: "JrfAssociatedPartnerComponent",
        components: {
            carousel
        },
        data() {
            return {
                prevIcon: "/images/previous.png",
                nextIcon: "/images/next.png",
                images: [],
                visibleImages: 6,
            };
        },
        mounted() {
            this.fetchPartnerImage();

            if (window.innerWidth <= 600) {
                this.visibleImages = 3;
            } else if (window.innerWidth <= 992) {
                this.visibleImages = 4;
            } else {
                this.visibleImages = 6;
            }
        },
        methods: {
            fetchPartnerImage() {
                axios.get(`/api/logo/partner`)
                    .then(response => {
                        this.images = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
        }
    }
</script>
<style lang="scss" scoped>
    .partners {
        position: relative;
        border-bottom: 2px solid #D4D4D4;

        .titles {
            font-size: 32px;
            font-weight: normal;
        }

        .prevnext {
            position: absolute;
            right: 15%;

            button {
                min-width: 48px;
                height: 48px;
                background-color: white;
            }

            .prev {
                border: 1px solid #7A0012;
                margin-right: 5%;
            }

            .next {
                border: 1px solid #7A0012;
            }
        }

        .partner-logo {
            img {
                width: auto;
                /*filter: grayscale(100%);*/
            }

            .owl-carousel {
                .owl-item {
                    div {
                        display: flex;
                        justify-content: center;
                    }
                }
            }
        }
    }

    /* Small devices (phones, 600px and down) */
    @media only screen and (max-width: 600px) {
        .partners {
            .titles {
                font-size: 16px;
            }

            .prevnext {
                right: 5%;

                button {
                    min-width: 24px;
                    height: 24px;
                    background-color: white;
                    display: flex;
                    align-items: center;
                    justify-content: center;

                    img {
                        width: 75%;
                    }
                }
            }
        }
    }
</style>

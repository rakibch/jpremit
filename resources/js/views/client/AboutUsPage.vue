<template>
    <div>
        <div class="body p-0">
            <div class="banner">
                <div class="overlay text-uppercase">
                    {{ cLang.about_us }}
                </div>
            </div>
            <div class="aboutus w-80 d-flex mx-auto flex-column mb-4">
                <div class="my-4 title text-center"></div>
                <div class="w-100">
                    <div class="row">
                        <div class="col-12 col-md-4 mb-5">
                            <img :src="presidentImg" class="img-thumbnail img-fluid" alt="">
                        </div>
                        <div class="col-12 col-md-8">
                            <div class="message d-flex flex-column">
                                <div class="name">{{ cLang.ceo_name }}</div>
                                <div class="desig">{{ cLang.jrf_ceo }}</div>
                                <div class="content mt-3 pr-5">
                                    <span v-html="cLang.chairman_msg_p1" class="d-block mb-3"></span>
                                    <span v-html="cLang.chairman_msg_p2" class="d-block mb-3"></span>
                                    <span v-html="cLang.chairman_msg_p3" class="d-block mb-3"></span>
                                    <span v-html="cLang.chairman_msg_p4" class="d-block mb-3"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="whychoose">
                <div class="title d-flex justify-content-center my-4">
                    {{ cLang.core_values }}
                </div>
                <div class="points w-75 mx-auto mb-4">
                    <div class="row">
                        <div class="col-12 col-md-6 mb-4">
                            <div class="d-flex align-items-center">
                                <img :src="cusCentricity" class="mx-3" alt=""/>
                                <div class="d-flex flex-column">
                                    {{ cLang.customer_centricity }}
                                    <span class="mt-2">
                                    {{ cLang.customer_satisfaction_priority }}
                                </span>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 col-md-6 mb-4">
                            <div class="d-flex align-items-center">
                                <img :src="innovation" class="mx-3"/>
                                <div class="d-flex flex-column">
                                    {{ cLang.innovation_creativeness }}
                                    <span class="mt-2">
                                    {{ cLang.to_create_unique_digital_remit_exp }}
                                </span>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 col-md-6 mb-4">
                            <div class="d-flex align-items-center">
                                <img :src="integrity" class="mx-3"/>
                                <div class="d-flex flex-column">
                                    {{ cLang.integrity }}
                                    <span class="mt-2">
                                    {{ cLang.integrity_transparency_actions }}
                                </span>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 col-md-6 mb-4">
                            <div class="d-flex align-items-center">
                                <img :src="collaboration" class="mx-3" alt=""/>
                                <div class="d-flex flex-column">
                                    {{ cLang.collaboration_common_obj }}
                                    <span class="mt-2">
                                    {{ cLang.to_create_collective_strength }}
                                </span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="promo mx-auto w-40 my-4" v-if="introVideo.file_url">
                <video autoplay controls class="w-100">
                    <source :src="'/' + introVideo.file_url" type="video/mp4">
                </video>
            </div>
            <div class="vpartner w-80 mx-auto">
                <div class="title mb-3 text-center">{{ cLang.valued_partners }}</div>
                <div class="partner-logo">
                    <ul>
                        <li v-for="(img, index) in images" :key="index">
                            <img :src="img.file_url" :alt="img.category">
                        </li>
                    </ul>
                </div>
            </div>
            <div class="activity w-80 mx-auto my-4">
                <div class="row">
                    <div class="col-md-12 mb-4">
                        <div class="row">
                            <div class="col-12 col-lg-4 mb-3 mb-lg-0">
                                <div class="albumbtn d-flex">
<!--                                    <button class="all py-2" @click="fetchGalleryAll">{{ cLang.all }}</button>-->
                                    <select class="selection py-2" name="album-name" id="album-name"
                                            @change="fetchAlbumImage($event)">
                                        <option value="">{{ cLang.select_album }}</option>
                                        <option v-for="album in albums" :value="album.album_name">{{ album.album_name
                                            }}
                                        </option>
                                    </select>
                                </div>
                            </div>
                            <div class="col-6 col-lg-6 d-flex align-items-center justify-content-lg-center">
                                <div class="title">
                                    {{ cLang.our_activities }}
                                </div>
                            </div>
<!--                            <div class="col-6 col-lg-2 d-flex justify-content-end">-->
<!--                                <div class="prevnext d-flex">-->
<!--                                    <button class="prev">-->
<!--                                        <img :src="prevIcon" alt="">-->
<!--                                    </button>-->
<!--                                    <button class="next">-->
<!--                                        <img :src="nextIcon" alt="">-->
<!--                                    </button>-->
<!--                                </div>-->
<!--                            </div>-->
                        </div>
                    </div>
                    <div class="col-md-12">
                        <div class="pictures">
                            <ul>
                                <li v-for="picture in pictures" @click="imgView(picture.image_url)">
                                    <img :src="picture.image_url" alt=""/>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- PictureView Modal Start -->
        <div v-if="imgModal" class="img-modal">
            <transition name="modal">
                <div class="modal-mask" @click="imgView">
                    <div class="modal-wrapper">
                        <div class="modal-container" @click.stop>
                            <div class="modal-body p-0">
                                <slot name="body">
                                    <img :src="fullViewImage" class="w-auto" alt="">
                                </slot>
                            </div>
                        </div>
                    </div>
                </div>
            </transition>
        </div>
    </div>
</template>

<script>
    export default {
        name: "AboutUsPage",
        data() {
            return {
                albums: [],
                images: [],
                pictures: [],
                imgModal: false,
                introVideo: {},
                fullViewImage: null,
                expandRed: "/images/expand_red.png",
                cusCentricity: "/images/customercentricity.png",
                innovation: "/images/innovation.png",
                integrity: "/images/integrity.png",
                collaboration: "/images/collaboration.png",
                presidentImg: "/images/President.jpg",
                prevIcon: "/images/previous.png",
                nextIcon: "/images/next.png",
                act01: "/images/act01.png",
                act02: "/images/act02.png",
                act03: "/images/act03.png",
                act04: "/images/act04.png",
                act05: "/images/act05.png",
                act06: "/images/act06.png",
                act07: "/images/act07.JPG",
                act08: "/images/act08.JPG",
                act09: "/images/act09.JPG",
                act10: "/images/act10.JPG",
                act11: "/images/act11.JPG",
                albumPicFixed: "/images/albumPicFixed.png",
            };
        },
        mounted() {
            this.fetchPartnerImage();
            this.fetchAlbumName();
            this.fetchGalleryAll();
            this.fetchIntroVideo();
        },
        methods: {
            fetchIntroVideo() {
                axios.get(`/api/fetch/introVideo`)
                    .then(response => {
                        this.introVideo = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            imgView(url) {
                this.imgModal = !this.imgModal;
                this.fullViewImage = url;
            },
            fetchAlbumImage(event) {
                axios.get(`/api/fetch/galleries/` + event.target.value)
                    .then(response => {
                        this.pictures = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            fetchGalleryAll() {
                axios.get(`/api/fetch/galleries`)
                    .then(response => {
                        this.pictures = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            fetchAlbumName() {
                axios.get(`/api/fetch/gallery/albumNameList`)
                    .then(response => {
                        this.albums = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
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
        },
    };
</script>

<style lang="scss" scoped>
    .body {
        .banner {
            background-image: url("/images/aboutusbg.png");

            .overlay {
                background-color: #6B000F;
                opacity: 0.9;
                padding: 5% 14%;
                font-size: 46px;
                line-height: 46px;
                color: white;
                font-weight: bold;
                text-transform: uppercase;
            }
        }

        .aboutus {
            .title {
                font-size: 32px;
            }

            img {
               // height: fit-content;
            }

            .message {
                background-color: white;

                .name {
                    font-size: 25px;
                }

                .desig {
                    font-size: 18px;
                    font-weight: bold;
                    //margin-top: -2%;
                    line-height: 24px;
                }

                .content {
                    font-size: 18px;
                    color: #696969;
                }
            }
        }

        .whychoose {
            .title {
                font-size: 32px;

                @media (max-width: 600px) {
                    font-size: 24px;
                }
            }

            .points {
                font-size: 22px;

                span {
                    font-size: 16px;
                    color: #696969;
                    margin-top: -2%;
                    line-height: 24px;
                }
            }
        }

        .promo {
            img {
                width: 100%;
            }
        }

        .vpartner {
            .title {
                font-size: 32px;
            }

            .partner-logo {
                ul {
                    list-style-type: none;
                    padding-left: -40px;
                    column-count: 6;
                    column-gap: 0;

                    @media (max-width: 600px) {
                        column-count: 3;
                    }

                    li {
                        padding: 4% 0;
                        width: 80%;
                        text-align: center;

                        @media (max-width: 600px) {
                            width: 90%;
                        }

                        img {
                            // max-height: 55px;
                        }
                    }
                }
            }
        }

        .activity {
            position: relative;

            .albumbtn {
                font-weight: 600;
                font-size: 17px;

                .all {
                    color: white;
                    background-color: #7A0012;
                    margin-right: 4%;
                    width: 88px;
                }

                .selection {
                    color: #7A0012;
                    border: 2px solid #7A0012;
                    background-color: white;
                    min-width: 164px;

                    @media (max-width: 600px) {
                        width: 100%;
                    }
                }

                .selection:focus {
                    outline: none;
                }
            }

            .title {
                font-size: 32px;

                @media (max-width: 600px) {
                    font-size: 24px;
                }
            }

            .pictures {
                img {
                    width: 100%;
                }

                ul {
                    list-style-type: none;
                    //padding-left: -40px;
                    column-count: 3;
                    column-gap: 2%;

                    li {
                        padding: 4% 0;

                        img {
                            //width: fit-content;
                            height: 100%;
                        }
                    }
                }
            }

            .prevnext {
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
        }
    }

    .img-modal {
        .modal-mask {
            .modal-wrapper {
                .modal-container {
                    width: fit-content;
                    background-color: #0000ffff;

                    .modal-body {
                        img {
                            height: 95vh;
                            width: auto;
                        }
                    }
                }
            }
        }
    }
</style>

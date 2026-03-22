<template>
    <div v-if="isActive">
        <transition name="modal">
            <div class="modal-mask">
                <div class="modal-wrapper">
                    <div class="modal-dialog modal-lg" role="document">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h5 class="modal-title">
                                    {{ cLang.news_details }}
                                </h5>
                                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                    <span aria-hidden="true" @click="cancel">&times;</span>
                                </button>
                            </div>
                            <div class="modal-body">
                                <div class="newsroom">
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div v-if="news.image" class="content__image">
                                                <a :href="'/' + news.image" target="_blank">
                                                    <img :src="'/' + news.image" :alt="news.title">
                                                </a>
                                            </div>
                                            <div class="content__date">
                                                {{ moment(news.date).format('MMMM DD, YYYY') }}
                                                <small class="float-right">
                                                    {{ news.category }}
                                                </small>
                                            </div>
                                            <div class="content__title">
                                                {{ news.title }}
                                            </div>
                                            <div v-if="news.description" class="content__description"
                                                 v-html="news.description"></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="modal-footer">
                                <button type="button" class="btn btn-secondary" @click="cancel">Close</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </transition>
    </div>
</template>

<script>
    export default {
        name: 'NewsDetailsViewModalBox',
        props: {
            isActive: {
                type: Boolean,
                default: false
            },
            news: {
                type: Object,
                default: {}
            }
        },
        methods: {
            cancel() {
                this.$emit('cancel');
            },
        }
    }
</script>

<style lang="scss" scoped>
    .body {
        .newsroom {
            .content {
                &__image {
                    height: 250px;
                    text-align: center;
                    margin-bottom: 20px;
                    padding-bottom: 20px;
                    border-bottom: 1px solid #ddd;

                    img {
                        max-height: 100%;
                    }
                }

                &__date {
                    color: orangered;
                    font-size: 14px;

                    small {
                        color: black;
                        font-size: 14px;
                    }
                }

                &__title {
                    margin: 0;
                    padding: 0;
                    display: block;
                    font-size: 18px;
                    font-weight: 600;
                    margin-bottom: 15px;
                }

                &__description {
                    display: block;
                    // font-size: 12px;
                }
            }
        }
    }
</style>

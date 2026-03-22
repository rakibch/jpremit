<template>
    <div class="w-100 mx-auto">
        <news-details-view-modal-box
            :is-active="isActiveModalBox"
            :news="this.news"
            @cancel="cancelModalBox"
        />

        <!-- Newsroom -->
        <div class="newsroom">
            <div class="w-75 mx-auto">
                <h2 class="newsroom__title">
                    {{ cLang.news_room }}
                </h2>

                <div class="newsroom__ticker">
                    <div class="row flex-nowrap">
                        <div class="col-12 col-lg-6 col-xl-4" v-for="news in newsList" :key="news.id">
                            <div class="newsroom__block" :style="{ height: newsRoomBlockMaxHeight }">
                                <div class="content">
                                    <div class="content__date">
                                        {{ moment(news.date).format('MMMM DD, YYYY') }}
                                        <small class="float-right">
                                            {{ news.category }}
                                        </small>
                                    </div>
                                    <div class="content__title">
                                        {{ news.title }}
                                    </div>
                                    <div class="content__link">
                                        <button class="btn btn-outline-secondary btn-sm" @click="showNewsDetails(news)">
                                            Read more..
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    import NewsDetailsViewModalBox from "../../admin/common/NewsDetailsViewModalBox";

    export default {
        name: 'NewsroomComponent',
        components: {
            NewsDetailsViewModalBox,
        },
        data() {
            return {
                news: {},
                newsList: [],
                isActiveModalBox: false,
                newsRoomBlockMaxHeight: 'auto',
            };
        },
        watch: {
            newsList() {
                this.setNewsRoomBlockMaxHeight();
            }
        },
        mounted() {
            this.fetchAllNews();
        },
        methods: {
            setNewsRoomBlockMaxHeight() {
                let _this = this;
                let heightRangeList = [];

                setTimeout(function () {
                    let newsroom__blocks = document.getElementsByClassName('newsroom__block');
                    newsroom__blocks.forEach(function (element) {
                        heightRangeList.push(element.offsetHeight || element.clientHeight);
                    });

                    _this.newsRoomBlockMaxHeight = Math.max(...heightRangeList) + 'px';
                }, 1000);
            },
            fetchAllNews() {
                axios.get(`/api/fetch/all/news?lang=${this.activeLang}`)
                    .then(response => {
                        this.newsList = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            showNewsDetails(news) {
                this.isActiveModalBox = true;
                this.news = news;
            },
            cancelModalBox() {
                this.isActiveModalBox = false;
                this.news = {};
            },
        },
    };
</script>

<style lang="scss" scoped>
    .body {
        .newsroom {
            padding: 80px 0;
            background: #ffffff;

            &__title {
                color: #363636;
                font-size: 2rem;
                font-weight: 600;
                line-height: 1.125;
                text-align: center;
                margin-bottom: 30px;
            }

            &__block {
                display: flex;
                border-radius: 10px;
                padding: 20px;
                background-color: white;
                border: 2px solid #00000040;

                &:hover {
                    border-color: #7a0012;
                }

                .content {
                    flex-grow: 1;

                    &__date {
                        color: orangered;
                        font-size: 14px;
                        font-weight: 700;
                        margin-bottom: 5px;

                        small {
                            color: black;
                        }
                    }

                    &__title {
                        margin: 0;
                        padding: 0;
                        display: block;
                        font-size: 14px;
                        font-weight: 400;
                        margin-bottom: 12px;
                    }

                    &__link {
                        text-align: right;
                    }
                }
            }

            &__ticker {
                overflow-y: hidden;
                overflow-x: scroll;
                padding: 25px 0;

                &::-webkit-scrollbar-track {
                    -webkit-box-shadow: inset 0 0 4px rgb(0 0 0 / 30%);
                    /* background-color: #7a0012; */
                    border-radius: 10px;
                }

                &::-webkit-scrollbar {
                    height: 12px;
                    background-color: #bfbfbf;
                    border-radius: 10px;
                }

                &::-webkit-scrollbar-thumb {
                    background-color: #7a0012;
                    border: 1px solid rgb(0 0 0 / 70%);
                    border-radius: 10px;
                }
            }
        }
    }
</style>

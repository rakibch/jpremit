<template>
    <div>
        <div class="body p-0">
            <div class="banner">
                <div class="overlay text-uppercase">
                    {{ cLang.jrf_agents }}
                </div>
            </div>
            <div class="content-body w-75 mx-auto my-5">
                <div class="row">
                    <div class="col-md-12 agent-address">
                        <ul class="agent-address__list">
                            <li v-for="(agentAddress, key) in agentAddresses" :key="key">
                                <h2 class="heading">
                                    {{ key }}
                                </h2>

                                <ul>
                                    <li v-for="address in agentAddress" :key="address.id">
                                        <h3 class="name">
                                            <i class="fa fa-home mr-2"></i>
                                            {{ address.name }}
                                        </h3>
                                        <address class="address">
                                            <a :href="address.map_url"
                                               target="_blank">
                                                <i class="fa fa-map-marker mr-2"></i>
                                                {{ address.address }}
                                            </a>
                                        </address>
                                        <h3 class="phone">
                                            <a :href="`tel:${address.phone}`">
                                                <i class="fa fa-phone mr-2"></i>
                                                {{ address.phone }}
                                            </a>
                                        </h3>
                                    </li>
                                </ul>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    export default {
        name: "AgentPage",
        data() {
            return {
                agentAddresses: [],
            };
        },
        mounted() {
            this.fetchAgentAddressesByPrefectureGroup();
        },
        methods: {
            fetchAgentAddressesByPrefectureGroup() {
                axios.get(`/api/fetch/agent-addresses-by-prefecture-group?lang=${this.activeLang}`)
                    .then(response => {
                        this.agentAddresses = response.data;
                    })
                    .catch(error => {
                        this.errors = error?.response?.data?.errors
                    });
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
            }
        }

        .agent-address {
            &__list {
                .heading {
                    font-size: 2rem;
                    font-weight: 600;
                    margin-bottom: 20px;
                }

                & > li {
                    margin-bottom: 25px;
                    padding-bottom: 25px;
                    border-bottom: 1px solid #dddddd;

                    &:hover {
                        border-color: #4c010c;
                    }

                    &:last-child {
                        margin-bottom: 0;
                        border-bottom: none;
                    }

                    & > ul {
                        display: flex;
                        flex-direction: column;
                        margin-left: 20px;

                        & > li {
                            border-bottom: 1px solid #dddddd;
                            padding-bottom: 20px;
                            margin-bottom: 20px;
                            width: fit-content;

                            &:last-child {
                                margin-bottom: 0;
                                border-bottom: none;
                            }

                            a {
                                color: inherit;
                                transition: all 0.3s ease-in-out;

                                &:hover {
                                    text-decoration: underline;
                                    color: #1a62ff;
                                }
                            }

                            i {
                                border: 1px solid #4c010c;
                                width: 23px;
                                height: 23px;
                                text-align: center;
                                line-height: 22px;
                                border-radius: 50%;
                                font-size: 14px;
                                background: #7a0012;
                                color: #f3e6e8;
                            }

                            .name {
                                font-size: 1.15rem;
                                font-weight: 700;
                                text-transform: uppercase;
                                margin-bottom: 8px;
                            }

                            .address {
                                margin-bottom: 8px;
                            }

                            .phone {
                                font-size: 1.05rem;
                                margin-bottom: 0;
                                color: #7a0012;
                                font-weight: 600;
                            }
                        }
                    }
                }
            }
        }
    }
</style>

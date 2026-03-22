<template>
    <div>
        <div class="body p-0">
            <div class="banner">
                <div class="overlay text-uppercase">
                    {{ cLang.jrf_global_offices }}
                </div>
            </div>
            <div class="content-body w-75 mx-auto my-5">
                <div class="row no-gutters">
                    <div class="col-12 col-md-4">
                        <div class="side-nav">
                            <div class="form-group country-select mb-0">
                                <label for="countrySelect" class="title">{{ cLang.jrf_global_offices }}</label>
                                <select class="form-control select-menu" id="countrySelect"
                                        placeholder="Select Office Name"
                                        v-model="ofcname" @change="fetchOffice">
                                    <option>{{ cLang.select_branch }}</option>
                                    <option v-for="ofc in officeNameList" :value="ofc.office_name">
                                        {{ ofc.office_name }}
                                    </option>
                                </select>
                            </div>
                            <div class="side-bottom d-flex flex-column justify-content-between">
                                <div class="branch">
                                    <div v-if="officeList.address" class="country">
                                        {{ officeList.office_name }}
                                    </div>
                                    <div v-if="officeList.address" class="country mt-2">
                                        Address: <br/>
                                        <span>{{ officeList.address }}</span>
                                    </div>
                                    <div v-if="officeList.phone_mobile" class="country mt-3">
                                        Phone: <br/>
                                        <span>{{ officeList.phone_mobile }}</span>
                                    </div>
                                    <div v-if="officeList.fax" class="country mt-3">
                                        Fax: <br/>
                                        <span>{{ officeList.fax }}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-12 col-md-8">
                        <div class="side-content">
                            <iframe :src="this.officeList.coordination" width="100%" height="400" style="border: 0;"
                                    allowfullscreen="" loading="lazy"></iframe>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    export default {
        name: "BranchesPage",
        data() {
            return {
                ofcname: null,
                officeNameList: [],
                officeList: {},
                findOffice: {},
                mapCoordination: null,
            };
        },
        mounted() {
            this.fetchOfficeName();
            this.fetchDefaultOffice();

            setTimeout(function () {
                $("#countrySelect option[value='Japan Office']").attr('selected', true);
            }, 1000);
        },
        methods: {
            fetchOfficeName() {
                axios.get(`/api/fetch/global/office/names`)
                    .then(response => {
                        this.officeNameList = response.data;
                    })
                    .catch(error => {
                        this.errors = error?.response?.data?.errors
                    })
            },
            fetchOffice() {
                this.mapCoordination = null;
                this.officeList = {};

                this.findOffice['office_name'] = this.ofcname;

                axios.post(`/api/fetch/global/office/address`, this.findOffice)
                    .then(response => {
                        this.officeList = response.data;
                    })
                    .catch(error => {
                        this.errors = error.response.data.errors
                    })
            },
            fetchDefaultOffice() {
                this.mapCoordination = null;
                this.officeList = {};

                this.findOffice['office_name'] = 'Japan Office';

                axios.post(`/api/fetch/global/office/address`, this.findOffice)
                    .then(response => {
                        this.officeList = response.data;
                    })
                    .catch(error => {
                        this.errors = error.response.data.errors
                    })
            }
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

        .side-nav {
            background-color: #7A0000;
            font-size: 16px;
            color: white;
            font-weight: 500;
            height: max-content;

            .country-select {
                padding: 2rem 1.5rem;

                .title {
                    color: white;
                    font-size: 16px;
                    margin-bottom: 0.5em;
                }

                .select-menu {
                    border: 1px solid white;
                    border-radius: 0;
                    background: #7A0000;
                    color: white;
                    font-size: 14px;
                }
            }

            .form-control::placeholder { /* Chrome, Firefox, Opera, Safari 10.1+ */
                color: white;
                opacity: 1; /* Firefox */
            }

            .side-bottom {
                background: #BE001C;
                padding: 1rem;

                .country {
                    color: white;
                    font-size: 16px;
                    line-height: 24px;
                    font-weight: 600;

                    span {
                        font-weight: normal;
                    }
                }
            }
        }

        .side-content {
            .title {
                font-size: 28px;
            }

            .bank-section {
                .bank {
                    border: 1px solid #e4e4e4;
                    width: 30%;
                    margin-right: 2%;
                    margin-bottom: 2%;

                    .name {
                        color: #7a0012;
                        font-weight: bold;
                        margin-top: 1%;
                    }
                }
            }
        }
    }
</style>

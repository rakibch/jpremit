<template>
    <card-component title="JRF Black Remit Card" icon="ballot">
        <form @submit.prevent="submit">
            <b-field label="Beneficiary Card" message="Details, Max 255 characters" horizontal>
                <b-textarea placeholder="Brief for Beneficiary Card" v-model="form.bencardbrief"
                            maxlength="255" rows="3" required/>
            </b-field>
            <b-field label="Auto - created Transaction" message="Details, Max 255 characters" horizontal>
                <b-textarea placeholder="Brief for Auto - created Transaction"
                            v-model="form.autotransactbrief" maxlength="255" rows="3" required/>
            </b-field>
            <b-field label="Use at Multiple ATM" message="Details, Max 255 characters" horizontal>
                <b-textarea placeholder="Brief for Use at Multiple ATM"
                            v-model="form.multipleatmbrief" maxlength="255" rows="3" required/>
            </b-field>

            <hr>
            <b-field horizontal>
                <b-field grouped>
                    <div class="control">
                        <b-button type="submit" variant="primary">Submit</b-button>
                    </div>
                    <div class="control">
                        <b-button type="button" @click="reset">Reset</b-button>
                    </div>
                </b-field>
            </b-field>
        </form>
    </card-component>
</template>

<script>
    import CardComponent from '../common/CardComponent'
    import mapValues from 'lodash/mapValues'

    export default {
        name: 'JrfBlackRemitCardComponent',
        components: {
            CardComponent,
        },
        data() {
            return {
                isLoading: false,
                form: {
                    bencardbrief: null,
                    autotransactbrief: null,
                    multipleatmbrief: null,
                },
            }
        },
        methods: {
            submit(id) {
                //
            },
            reset() {
                this.form = mapValues(this.form, item => {
                    if (item && typeof item === 'object') {
                        return []
                    }
                    return null
                });
            },
        }
    }
</script>

<template>
    <card-component title="JRF Eco Card" icon="ballot">
        <form @submit.prevent="submit">
            <b-field label="International Remittance" message="Details, Max 255 characters" horizontal>
                <b-textarea placeholder="Brief for International Remittance"
                            v-model="form.onlinetransbrief" maxlength="255" rows="3" required/>
            </b-field>
            <b-field label="Domestic Money Transfer" message="Details, Max 255 characters" horizontal>
                <b-textarea placeholder="Brief for Domestic Money Transfer"
                            v-model="form.multiplebenbrief" maxlength="255" rows="3" required/>
            </b-field>
            <b-field label="Easy withdraw money/check Wallet balance with ATM PIN"
                     message="Details, Max 255 characters" horizontal>
                <b-textarea
                    placeholder="Brief for Easy withdraw money/check Wallet balance with ATM PIN"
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
    import mapValues from "lodash/mapValues";

    export default {
        name: 'JrfEcoCardComponent',
        components: {
            CardComponent,
        },
        data() {
            return {
                isLoading: false,
                form: {
                    onlinetransbrief: null,
                    multiplebenbrief: null,
                    multipleatmbrief: null,
                },
            }
        },
        methods: {
            submit() {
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
        },
    }
</script>

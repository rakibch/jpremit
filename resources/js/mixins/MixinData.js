import moment from 'moment';

export default {
    moment: moment,
    languageList: [
        {
            'id': 'en',
            'code': 'EN',
            'name': 'English',
            'flag': '/images/country-flags/us.png'
        },
        {
            'id': 'ja',
            'code': 'JA',
            'name': 'Japanese',
            'flag': '/images/country-flags/jp.png'
        },
        {
            'id': 'cn',
            'code': 'CN',
            'name': 'Chinese',
            'flag': '/images/country-flags/cn.png'
        },
        {
            'id': 'ko',
            'code': 'KO',
            'name': 'Korean',
            'flag': '/images/country-flags/kr.png'
        },
        {
            'id': 'vi',
            'code': 'VI',
            'name': 'Vietnamese',
            'flag': '/images/country-flags/vn.png'
        },
        {
            'id': 'id',
            'code': 'ID',
            'name': 'Indonesian',
            'flag': '/images/country-flags/id.png'
        },
        {
            'id': 'pt',
            'code': 'PT',
            'name': 'Portuguese',
            'flag': '/images/country-flags/br.png'
        },
        {
            'id': 'bn',
            'code': 'BN',
            'name': 'Bangla',
            'flag': '/images/country-flags/bd.png'
        },
    ],
    countryPaymentMethods: [
        {
            id: 'account_deposit',
            text: 'Account Deposit',
        },
        {
            id: 'cash_pickup',
            text: 'Cash Pickup',
        },
        {
            id: 'wallet',
            text: 'Wallet',
        },
        {
            id: 'home_delivery',
            text: 'Home Delivery',
        },
        {
            id: 'card_pay',
            text: 'Card Pay',
        },
        {
            id: 'instant_bank_credit',
            text: 'Instant Bank Credit',
        },
    ],
}

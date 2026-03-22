export default [
	{
      path: '/admin/v1/login',
      name: 'home',
      component: () => import('../views/admin/RateForms')
    },
    {
        path: '/admin/toppageforms',
        name: 'toppageforms',
        component: () => import('../views/admin/TopPageForms')
    },
    {
        path: '/admin/commonforms',
        name: 'commonforms',
        component: () => import('../views/admin/CommonForms')
    },
    {
        path: '/admin/setupforms',
        name: 'setupforms',
        component: () => import('../views/admin/SetupForms')
    },
    {
        path: '/admin/aboutusforms',
        name: 'aboutusforms',
        component: () => import('../views/admin/AboutUsForms')
    },
    {
        path: '/admin/q&aforms',
        name: 'q&aforms',
        component: () => import('../views/admin/QuestionAnswerForms')
    },
    {
        path: '/admin/news',
        name: 'news',
        component: () => import('../views/admin/NewsForms')
    },
    {
        path: '/admin/howtosendmoneyforms',
        name: 'howtosendmoneyforms',
        component: () => import('../views/admin/HowToSendMoneyForms')
    },
    {
        path: '/admin/howtoregisterforms',
        name: 'howtoregisterforms',
        component: () => import('../views/admin/HowToRegisterForms')
    },
    {
        path: '/admin/rateforms',
        name: 'rateforms',
        component: () => import('../views/admin/RateForms')
    },
    /*{
        path: '/admin/profile',
        name: 'profile',
        component: () => import('../views/admin/ProfileForms')
    },*/
    {
        path: '/admin/languageforms',
        name: 'Language',
        component: () => import('../views/admin/LanguageForms')
    },
    {
        path: '/admin/activitylogs',
        name: 'Activity Logs',
        component: () => import('../views/admin/ActivityLogForms')
    },

];

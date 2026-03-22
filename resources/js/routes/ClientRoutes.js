import FrontPage from "../views/client/FrontPage";
import AboutUsPage from "../views/client/AboutUsPage";
import CompanyProfilePage from "../views/client/CompanyProfilePage";
import FeeExchangeRatePage from "../views/client/FeeExchangeRatePage";
import DownloadPage from "../views/client/DownloadPage";
import HowToCommonPage from "../views/client/HowToCommonPage";
import ContactUsPage from "../views/client/ContactUsPage";
import BranchesPage from "../views/client/BranchesPage";
import AgentsPage from "../views/client/AgentsPage";
import TodayRatesPage from "../views/client/TodayRatesPage";
import GlobalOffices from "../views/client/GlobalOffices";
import AboutLawson from "../views/client/AboutLawson";
import JRFGallery from "../views/client/JRFGallery";
import HowToCloseYourAccount from "../views/client/HowToCloseYourAccount";

export default [
    {
        name: 'top',
        path: '/',
        component: FrontPage
    },
    {
        name: 'aboutus',
        path: '/aboutus',
        component: AboutUsPage
    },
    {
        name: 'companyprofile',
        path: '/cprofile',
        component: CompanyProfilePage
    },
    {
        name: 'feerate',
        path: '/feerate',
        component: FeeExchangeRatePage
    },
    {
        name: 'download',
        path: '/download',
        component: DownloadPage
    },
    {
        name: 'howto',
        path: '/howto',
        component: HowToCommonPage
    },
    {
        name: 'contactus',
        path: '/contactus',
        component: ContactUsPage
    },
    {
        name: 'branches',
        path: '/branches',
        component: BranchesPage
    },
    {
        name: 'agents',
        path: '/agents',
        component: AgentsPage
    },
    {
        name: 'today-rates',
        path: '/today-rates',
        component: TodayRatesPage
    },
    {
        name: 'global-offices',
        path: '/global-offices',
        component: GlobalOffices
    },
    {
        name: 'about-lawson',
        path: '/about-lawson',
        component: AboutLawson
    },
    {
        name: 'jrf-gallery',
        path: '/jrf-gallery',
        component: JRFGallery
    },
    {
        name: 'account-deletion',
        path: '/account-deletion',
        component: HowToCloseYourAccount
    },
    {
        name: 'jp',
        path: '/jp',
        component: FrontPage
    },

];

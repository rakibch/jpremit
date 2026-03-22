import AdminRoutes from "./AdminRoutes";
import ClientRoutes from "./ClientRoutes";
import TwoFARoutes from "./TwoFARoutes";

export default [
    ...AdminRoutes,
    ...ClientRoutes,
    ...TwoFARoutes,
];
